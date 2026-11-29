using System;
using System.ComponentModel;
using System.IO;
using System.Runtime.InteropServices;
using System.Text;
using System.Xml;

namespace Pips
{
    public static class PEManifest
    {
        private static readonly IntPtr ManifestType = new IntPtr(24);
        private static readonly IntPtr ApplicationId = new IntPtr(1);
        // Language of ID 1 in the Godot Windows x64 template.
        private const ushort TemplateLanguage = 0x0409;

        [DllImport("kernel32", SetLastError = true, CharSet = CharSet.Unicode)]
        private static extern IntPtr LoadLibraryEx(string file, IntPtr reserved, uint flags);
        [DllImport("kernel32", SetLastError = true)]
        private static extern bool FreeLibrary(IntPtr module);
        [DllImport("kernel32", SetLastError = true, CharSet = CharSet.Unicode)]
        private static extern IntPtr FindResourceEx(IntPtr module, IntPtr type, IntPtr name, ushort language);
        [DllImport("kernel32", SetLastError = true)]
        private static extern int SizeofResource(IntPtr module, IntPtr resource);
        [DllImport("kernel32", SetLastError = true)]
        private static extern IntPtr LoadResource(IntPtr module, IntPtr resource);
        [DllImport("kernel32", SetLastError = true)]
        private static extern IntPtr LockResource(IntPtr resource);
        [DllImport("kernel32", SetLastError = true, CharSet = CharSet.Unicode)]
        private static extern IntPtr BeginUpdateResource(string file, bool deleteExisting);
        [DllImport("kernel32", SetLastError = true, CharSet = CharSet.Unicode)]
        private static extern bool UpdateResource(IntPtr handle, IntPtr type, IntPtr name, ushort language, byte[] bytes, int length);
        [DllImport("kernel32", SetLastError = true, CharSet = CharSet.Unicode)]
        private static extern bool EndUpdateResource(IntPtr handle, bool discard);

        public static string Read(string exe)
        {
            const uint LoadAsData = 0x02;
            IntPtr module = LoadLibraryEx(exe, IntPtr.Zero, LoadAsData);
            if (module == IntPtr.Zero) throw new Win32Exception();
            try
            {
                IntPtr manifest = FindResourceEx(module, ManifestType, ApplicationId, TemplateLanguage);
                if (manifest == IntPtr.Zero) throw new Win32Exception();
                int length = SizeofResource(module, manifest);
                IntPtr data = LockResource(LoadResource(module, manifest));
                if (length <= 0 || data == IntPtr.Zero) throw new Win32Exception();
                byte[] bytes = new byte[length];
                Marshal.Copy(data, bytes, 0, length);
                using (var source = new StreamReader(new MemoryStream(bytes)))
                {
                    return source.ReadToEnd().TrimEnd('\0');
                }
            }
            finally
            {
                FreeLibrary(module);
            }
        }

        public static void SetPerMonitorV2(string exe)
        {
            var doc = new XmlDocument { XmlResolver = null };
            doc.LoadXml(Read(exe));
            var ns = new XmlNamespaceManager(doc.NameTable);
            ns.AddNamespace("asm", "urn:schemas-microsoft-com:asm.v1");
            ns.AddNamespace("app", "urn:schemas-microsoft-com:asm.v3");
            const string DpiNs = "http://schemas.microsoft.com/SMI/2016/WindowsSettings";
            ns.AddNamespace("ws", DpiNs);
            XmlNode settings = doc.SelectSingleNode("/asm:assembly/app:application/app:windowsSettings", ns);
            if (settings == null) throw new InvalidDataException("Unexpected Godot application manifest.");
            XmlNode awareness = settings.SelectSingleNode("ws:dpiAwareness", ns);
            if (awareness == null)
            {
                awareness = doc.CreateElement("dpiAwareness", DpiNs);
                settings.AppendChild(awareness);
            }
            awareness.InnerText = "PerMonitorV2";
            byte[] data = Encoding.UTF8.GetBytes(doc.OuterXml);
            IntPtr handle = BeginUpdateResource(exe, false);
            if (handle == IntPtr.Zero) throw new Win32Exception();
            if (!UpdateResource(handle, ManifestType, ApplicationId, TemplateLanguage, data, data.Length))
            {
                var error = new Win32Exception();
                EndUpdateResource(handle, true);
                throw error;
            }
            if (!EndUpdateResource(handle, false)) throw new Win32Exception();
            if (!Read(exe).Contains(">PerMonitorV2<"))
                throw new InvalidDataException("PerMonitorV2 could not be read back.");
        }
    }
}
