// The Godot HWND receives multi-rect interactive input (mailbox, depot pill,
// notice board, outpost, quickbar, dynamic track event pill, optional train).
// Its owned mouse-transparent layered window presents all pixels across the
// panoramic desktop strip without stealing focus or blocking desktop clicks.
#define WIN32_LEAN_AND_MEAN
#define NOMINMAX
#include <windows.h>
#include <dwmapi.h>
#include <shellapi.h>
#include <cwchar>

#include <godot_cpp/classes/image.hpp>
#include <godot_cpp/classes/ref_counted.hpp>
#include <godot_cpp/core/class_db.hpp>
#include <godot_cpp/godot.hpp>
#include <godot_cpp/variant/rect2i.hpp>
#include <godot_cpp/variant/typed_array.hpp>

using namespace godot;

class PipLayer : public RefCounted {
    GDCLASS(PipLayer, RefCounted)

    static constexpr const wchar_t *CLASS_NAME = L"PipsDeskRailwayArtwork";
    HWND art = nullptr;
    HDC dc = nullptr;
    HBITMAP bitmap = nullptr;
    HGDIOBJ previous = nullptr;
    uint8_t *pixels = nullptr;
    SIZE buffer_size = {};

    static HWND own_window(int64_t handle) {
        HWND window = reinterpret_cast<HWND>(static_cast<intptr_t>(handle));
        DWORD pid = 0;
        return GetWindowThreadProcessId(window, &pid) && pid == GetCurrentProcessId() ? window : nullptr;
    }

    void release_bitmap() {
        if (bitmap) {
            SelectObject(dc, previous);
            DeleteObject(bitmap);
            bitmap = nullptr;
            pixels = nullptr;
        }
    }

    bool prepare_buffer(int width, int height) {
        if (bitmap && buffer_size.cx == width && buffer_size.cy == height) {
            return true;
        }
        release_bitmap();
        if (!dc) {
            dc = CreateCompatibleDC(nullptr);
        }
        if (!dc) {
            return false;
        }
        BITMAPINFO info = {};
        info.bmiHeader.biSize = sizeof(BITMAPINFOHEADER);
        info.bmiHeader.biWidth = width;
        info.bmiHeader.biHeight = -height; // Top-down, as in the Godot image.
        info.bmiHeader.biPlanes = 1;
        info.bmiHeader.biBitCount = 32;
        info.bmiHeader.biCompression = BI_RGB;
        void *data = nullptr;
        bitmap = CreateDIBSection(dc, &info, DIB_RGB_COLORS, &data, nullptr, 0);
        if (!bitmap) {
            return false;
        }
        previous = SelectObject(dc, bitmap);
        pixels = static_cast<uint8_t *>(data);
        buffer_size = {width, height};
        return true;
    }

    bool create_art_window(HWND owner) {
        WNDCLASSW wc = {};
        wc.lpfnWndProc = DefWindowProcW;
        wc.hInstance = GetModuleHandleW(nullptr);
        wc.lpszClassName = CLASS_NAME;
        if (!RegisterClassW(&wc) && GetLastError() != ERROR_CLASS_ALREADY_EXISTS) {
            return false;
        }
        const DWORD styles = WS_EX_LAYERED | WS_EX_TRANSPARENT | WS_EX_NOACTIVATE |
                             WS_EX_TOOLWINDOW | WS_EX_TOPMOST;
        art = CreateWindowExW(styles, CLASS_NAME, L"Pip's Desk Railway - artwork",
                WS_POPUP, 0, 0, 1, 1, owner, nullptr, wc.hInstance, nullptr);
        return art != nullptr;
    }

protected:
    static void _bind_methods() {
        ClassDB::bind_method(D_METHOD("present", "owner_handle", "frame"), &PipLayer::present);
        ClassDB::bind_method(D_METHOD("set_hit_regions", "owner_handle", "mailbox", "pill"), &PipLayer::set_hit_regions);
        ClassDB::bind_method(D_METHOD("set_hit_rects", "owner_handle", "rects"), &PipLayer::set_hit_rects);
        ClassDB::bind_method(D_METHOD("set_hit_region_rects", "owner_handle", "rects"), &PipLayer::set_hit_rects);
        ClassDB::bind_method(D_METHOD("hide_artwork"), &PipLayer::hide_artwork);
        ClassDB::bind_method(D_METHOD("has_bottom_auto_hide_bar", "owner_handle"), &PipLayer::has_bottom_auto_hide_bar);
        ClassDB::bind_method(D_METHOD("has_fullscreen_window", "owner_handle"), &PipLayer::has_fullscreen_window);
    }

public:
    bool set_hit_regions(int64_t owner_handle, Rect2i mailbox, Rect2i pill) {
        TypedArray<Rect2i> rects;
        if (mailbox.has_area()) {
            rects.append(mailbox);
        }
        if (pill.has_area()) {
            rects.append(pill);
        }
        return set_hit_rects(owner_handle, rects);
    }

    bool set_hit_rects(int64_t owner_handle, const TypedArray<Rect2i> &rects) {
        HWND owner = own_window(owner_handle);
        if (!owner) {
            return false;
        }
        HRGN region = CreateRectRgn(0, 0, 0, 0);
        if (!region) {
            return false;
        }
        for (int i = 0; i < rects.size(); ++i) {
            const Rect2i r = rects[i];
            if (!r.has_area()) {
                continue;
            }
            HRGN part = CreateRectRgn(r.position.x, r.position.y, r.get_end().x, r.get_end().y);
            if (!part) {
                DeleteObject(region);
                return false;
            }
            const int result = CombineRgn(region, region, part, RGN_OR);
            DeleteObject(part);
            if (result < NULLREGION) {
                DeleteObject(region);
                return false;
            }
        }
        if (!SetWindowRgn(owner, region, TRUE)) {
            DeleteObject(region);
            return false;
        }
        return true; // Windows owns the region after success.
    }

    void hide_artwork() {
        if (art) {
            ShowWindow(art, SW_HIDE);
        }
    }

    bool has_bottom_auto_hide_bar(int64_t owner_handle) {
        HWND owner = own_window(owner_handle);
        MONITORINFO info = {sizeof(MONITORINFO)};
        if (!owner || !GetMonitorInfoW(MonitorFromWindow(owner, MONITOR_DEFAULTTONEAREST), &info)) {
            return false;
        }
        APPBARDATA query = {};
        query.cbSize = sizeof(query);
        query.uEdge = ABE_BOTTOM;
        query.rc = info.rcMonitor;
        return SHAppBarMessage(ABM_GETAUTOHIDEBAREX, &query) != 0;
    }

    bool has_fullscreen_window(int64_t owner_handle) {
        HWND owner = own_window(owner_handle);
        HWND foreground = GetForegroundWindow();
        if (!owner || !foreground || own_window(reinterpret_cast<intptr_t>(foreground)) ||
                IsIconic(foreground) || !IsWindowVisible(foreground)) {
            return false;
        }
        wchar_t class_name[64] = {};
        GetClassNameW(foreground, class_name, 64);
        if (std::wcscmp(class_name, L"Progman") == 0 || std::wcscmp(class_name, L"WorkerW") == 0 ||
                std::wcscmp(class_name, L"Shell_TrayWnd") == 0 || std::wcscmp(class_name, L"Shell_SecondaryTrayWnd") == 0) {
            return false;
        }
        if (IsZoomed(foreground) && (GetWindowLongPtrW(foreground, GWL_STYLE) & WS_CAPTION) == WS_CAPTION) {
            return false;
        }
        RECT bounds = {};
        if (FAILED(DwmGetWindowAttribute(foreground, DWMWA_EXTENDED_FRAME_BOUNDS, &bounds, sizeof(bounds))) &&
                !GetWindowRect(foreground, &bounds)) {
            return false;
        }
        MONITORINFO info = {sizeof(MONITORINFO)};
        if (!GetMonitorInfoW(MonitorFromWindow(owner, MONITOR_DEFAULTTONEAREST), &info)) {
            return false;
        }
        const RECT &monitor = info.rcMonitor;
        return bounds.left <= monitor.left && bounds.top <= monitor.top &&
               bounds.right >= monitor.right && bounds.bottom >= monitor.bottom;
    }

    // The transparent SubViewport renders premultiplied RGBA. Windows expects
    // premultiplied BGRA. Nearest-neighbor sampling keeps the pixel art sharp.
    bool present(int64_t owner_handle, const Ref<Image> &frame) {
        HWND owner = own_window(owner_handle);
        if (!owner || frame.is_null() || frame->get_format() != Image::FORMAT_RGBA8 ||
                frame->get_width() <= 0 || frame->get_height() <= 0) {
            return false;
        }
        if (!art && !create_art_window(owner)) {
            return false;
        }
        RECT client = {};
        POINT origin = {};
        if (!GetClientRect(owner, &client) || !ClientToScreen(owner, &origin)) {
            return false;
        }
        const int w = client.right, h = client.bottom;
        if (w <= 0 || h <= 0 || w > 8192 || h > 8192 || !prepare_buffer(w, h)) {
            return false;
        }
        const PackedByteArray bytes = frame->get_data();
        const uint8_t *src = bytes.ptr();
        const int sw = frame->get_width(), sh = frame->get_height();
        for (int y = 0; y < h; ++y) {
            const uint8_t *row = src + (int64_t(y) * sh / h) * sw * 4;
            uint8_t *out = pixels + y * w * 4;
            for (int x = 0; x < w; ++x, out += 4) {
                const uint8_t *p = row + (int64_t(x) * sw / w) * 4;
                out[0] = p[2];
                out[1] = p[1];
                out[2] = p[0];
                out[3] = p[3];
            }
        }
        POINT zero = {};
        BLENDFUNCTION blend = {AC_SRC_OVER, 0, 255, AC_SRC_ALPHA};
        if (!UpdateLayeredWindow(art, nullptr, &origin, &buffer_size, dc, &zero, 0, &blend, ULW_ALPHA)) {
            return false;
        }
        if (!IsWindowVisible(art)) {
            ShowWindow(art, SW_SHOWNOACTIVATE);
        }
        return true;
    }

    ~PipLayer() {
        if (art) {
            DestroyWindow(art);
            UnregisterClassW(CLASS_NAME, GetModuleHandleW(nullptr));
        }
        release_bitmap();
        if (dc) {
            DeleteDC(dc);
        }
    }
};

static void initialize_station(ModuleInitializationLevel level) {
    if (level == MODULE_INITIALIZATION_LEVEL_SCENE) {
        GDREGISTER_CLASS(PipLayer);
    }
}

static void uninitialize_station(ModuleInitializationLevel) {}

extern "C" GDExtensionBool GDE_EXPORT pip_station_init(
        GDExtensionInterfaceGetProcAddress get_proc,
        GDExtensionClassLibraryPtr library, GDExtensionInitialization *initialization) {
    GDExtensionBinding::InitObject init(get_proc, library, initialization);
    init.register_initializer(initialize_station);
    init.register_terminator(uninitialize_station);
    init.set_minimum_library_initialization_level(MODULE_INITIALIZATION_LEVEL_SCENE);
    return init.init();
}
