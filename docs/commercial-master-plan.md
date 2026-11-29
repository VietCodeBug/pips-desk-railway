# Pip’s Desk Railway — Commercial Master Plan & Product Roadmap (v2.0)

> **Status:** Approved Pivot from 400×96 Mini-Widget Prototype to Full-Scale Commercial Indie Desktop Game  
> **Owner:** ATLAS (CTO & Project Manager, TPD)  
> **Engine & Target:** Godot 4.7.2-stable (GDScript), Windows 11/10 x64 (Steam + itch.io + Windows Store/GDK-ready)  
> **Target Pricing:** **US$5.99** Base Game (Free Steam Demo of Chapter 1) · Optional Cosmetic/Seasonal Expansions ($2.99) · Zero Microtransactions / Zero Pay-to-Win

---

## 1. Executive Summary & Pivot Rationale

The initial `400 × 96` overlay prototype proved technical feasibility (transparent window, taskbar docking, click-through, no focus steal), but as a commercial product it was **too small on screen, visually static, and lacked long-term gameplay depth**. Players will not pay for a tiny 5-minute desktop widget.

**Pip’s Desk Railway v2.0** transforms the project into a **Full-Width Panoramic Desktop Railway & Cozy Postal Management Sim** positioned alongside successful indie desktop companions (*Rusty’s Retirement*, *Spirit City: Lofi Sessions*, *Cornerpond*):

1. **Full Desktop Presence (Panoramic Strip):** Spans across the entire bottom work area of the user’s monitor above the taskbar (`WorkAreaWidth × 136` logical px by default, with `Wide 1360×136` and `Compact 720×120` presets). Trains physically travel across the desktop between a rich **Home Depot** on the left, a **Living Scenic Railway** across the center, and **Changing Destination Outposts** on the right.
2. **Deep, Multi-Week Progression (15–30+ Hours):** Multi-chapter world map (5 Biomes, 12+ Towns), unlockable Locomotives & Rolling Stock Carriages, branching trackside events, daily dispatch contracts, station diorama building, NPC visitors, and a 24+ Postcard & Stamp Compendium.
3. **Cozy Productivity Companion:** Runs quietly while the user works/codes/studies without ever stealing focus, with optional **Express Focus Timer** (Pomodoro runs tied to express train dispatches) and a toggleable **Ambient Soundscape Mixer** (rain, steam chug, rails, lo-fi).

---

## 2. Commercial Positioning & Monetization Strategy

| Dimension | Specification |
|---|---|
| **Genre** | Cozy Idle Desktop Railway · Narrative Postal & Diorama Sim |
| **Target Audience** | Cozy gamers, remote workers, students, pixel-art & train enthusiasts, *Rusty’s Retirement* / *Spirit City* players |
| **Primary Platform** | Steam (Windows x64 first; Steam Deck / Linux / macOS phase 2) + itch.io |
| **Pricing Model** | **US$5.99** one-time purchase (Launch week 15% off -> $5.09; regional pricing enabled) |
| **Acquisition Funnel** | **Free Steam Demo** (Chapter 1: Clover Valley Line, 2 locomotives, 3 carriages, basic depot decor) -> Wishlist -> Full Release |
| **Post-Launch Revenue** | Seasonal Expansion DLCs ($2.99 each: *Cherry Blossom Express*, *Frostpeak Winter Festival*) + Original Lo-Fi Soundtrack ($2.99). **No gacha, no energy timers, no MTX.** |
| **Quality Bar** | 60 FPS crisp pixel art, layered parallax & weather, zero focus steal, sub-40MB RAM idle footprint, full audio/focus settings, Steam Achievements & Cloud Save ready. |

---

## 3. Core Commercial Gameplay Loop

### 3.1 Dual-Tempo Loop (Idle + Active)
1. **Dispatch & Schedule (Idle Backbone):**
   - Player assigns a **Locomotive + Carriages** to an unlocked **Route** (or enables **Auto-Dispatch Loop** for passive background runs while working).
   - Train departs **Home Depot (Left)** -> travels across the **Panoramic Desktop Track (Center)** -> reaches **Destination Outpost (Right)** -> loads return mail/cargo -> returns to Home Depot.
   - Generates **Coins/Tickets** (economy currency), **Town Reputation**, and **Delivery Logs**.
2. **Trackside Events & Choices (Active Engagement):**
   - During journeys, dynamic **Event Bubbles** appear along the track or at the depot (signal faults, stranded travelers, stray animals, express rush parcels, weather shifts, mystery cargo).
   - **Zero Punishment Rule:** If the user is busy typing/gaming and ignores an event, Pip auto-resolves safely with standard rewards. Clicking and making a smart choice grants **bonus Postage Stamps, rare Postcards, Reputation, and branching story outcomes**.
3. **Upgrade, Customize & Collect (Long-Term Meta):**
   - Spend **Coins** to unlock/upgrade **Locomotives** (speed, fuel efficiency, visual style) and **Carriages** (Mail Van, Bakery Car, Tea Lounge, Greenhouse Car, Cargo Flatbed, Observation Caboose — each visibly attached to the train on desktop!).
   - Spend **Postage Stamps** to unlock new **Chapters/Routes**, **Station Upgrades** (Signal Tower, Tea Kiosk, Cargo Crane, Lantern Posts), and **30+ Diorama Props** placed on the desktop strip.
   - Complete **Daily/Chapter Dispatch Contracts** and fill the **Illustrated Postcard Album** & **Train Encyclopedia**.

### 3.2 Productivity Companion Layer (Optional, Non-Intrusive)
- **Express Focus Run:** Start a 15 / 25 / 45 / 60-minute focus session; the train embarks on a continuous scenic express run across the desktop and delivers a **Focus Crate** (bonus Stamps + Coins) on completion.
- **Ambient Soundscape Mixer:** Independent volume sliders for *Train Chug & Rails*, *Station Rain*, *Cozy Cafe/Bakery*, and *Soft Lo-Fi Chimes* (muted by default on first boot or toggled from Control Drawer / Tray).

---

## 4. World Structure & Content Scope

### 4.1 Panoramic Desktop Anatomy (`WorkAreaWidth × 136` default)
- **Left Anchor (`0..340px`) — Willowbrook Home Depot:**
  - Main Station Building (upgradable tiers 1–3), Pip’s Character Platform (idle animations: reading mail, sipping tea, waving flag, napping in rain), Mailbox, Signal Tower, Bench & Notice Board, 6 customizable Station Decor Slots, Visiting NPCs.
- **Center Span (`340px .. W-260px`) — Panoramic Scenic Railway:**
  - Continuous multi-layer pixel railway track spanning the desktop width.
  - Procedural/biome-matched trackside scenery segments (meadow fences, pine trees, stone viaduct bridge, mossy tunnel arch, milepost signs, level crossing gate, lantern posts).
  - Real-time animated train consist (Locomotive + up to 4 visible Carriages + steam/smoke particles) moving across the full width!
  - Weather & Day/Dusk/Night cycle (Clear Sun, Morning Mist, Light Rain, Golden Sunset, Starry Night/Fireflies — syncable to system clock or manual cycle).
- **Right Anchor (`W-260px .. W`) — Destination Outpost:**
  - Dynamically swaps visual facade based on selected active route (e.g., *Clover Bakery Stall*, *Gull Cove Pier*, *Maple Tea Pavilion*, *Lantern Canal Dock*, *Frostpeak Observatory*).

### 4.2 Five Commercial Chapters (12+ Named Stops)
| Chapter | Region / Biome | Key Stops | Core Mechanics Introduced |
|---|---|---|---|
| **Ch. 1** | **Clover Valley Line** *(Vertical Slice)* | Clover Bakery · Old Mill · Sunlit Bridge | Core Dispatch, Mail/Cargo, Weather (Mist/Sun), Tea/Bakery Cars, Postcard Variants |
| **Ch. 2** | **Misty Pine & Harbour** *(Vertical Slice)* | Pinewood Halt · Gull Cove · Lighthouse Pier | Fog Signal Timing, Coastal Rain, Harbour Freight, Gull & Captain NPCs |
| **Ch. 3** | **Amber Maple Mountain** | Stone Viaduct · Mossy Tunnel · Tea Summit | Steep Grade Power (Locomotive stats), Tunnel Lanterns, Multi-car Consists |
| **Ch. 4** | **Lantern Canal Night Line** | Willow Wharf · Paper Market · Clocktower | Night Cycle, Firefly/Lantern Lighting, Express Rush Contracts |
| **Ch. 5** | **Frostpeak Starlight Express** | Pine Lodge · Hot Spring Inn · Northern Observatory | Snow Weather, 4-Car Flagship Consists, Festival Finale & Endless Mastery |

---

## 5. Phased Commercial Roadmap

### Phase 1 — Panoramic Architecture & Product Blueprint *(Current Sprint — Week 1)*
- **Goal:** Establish commercial GDD, panoramic desktop window shell (`WorkAreaWidth × 136` + presets), dynamic multi-zone passthrough, zero focus steal, tray controls, and modular data-driven Godot architecture.
- **Owners:** NOVA (Commercial GDD & UX), ORION (Tech Architecture + Panoramic Overlay Shell merging `b4e946d`).

### Phase 2 — Vertical Slice (Commercial Core Loop: Chapters 1 & 2) *(Weeks 2–3)*
- **Goal:** Playable commercial vertical slice with full panoramic train movement, 2 biomes (6 stops), 2 locomotives + 4 carriages, economy (Coins/Stamps/Reputation), 8+ dynamic trackside events, Control Drawer (Map, Trains, Contracts, Decor, Album, Focus/Audio, Settings), save_v2 atomic persistence, and crisp pixel-art sprites + English narrative copy.
- **Owners:** CIPHER (Gameplay Systems & UI), PIXEL (Panoramic Art, Sprites, Biomes, Postcards), MUSE (Narrative, Events, Contracts, Postcard Copy).

### Phase 3 — Full Content Expansion (Chapters 3–5, Audio, Steam Integration) *(Weeks 4–6)*
- **Goal:** Complete all 5 chapters (12+ stops), 4 locomotives, 6+ carriages, 30+ decor props, 24+ postcards, ambient audio mixer, onboarding tutorial, and Steam/Achievements/Cloud-save hooks.
- **Owners:** CIPHER, PIXEL, MUSE, ORION.

### Phase 4 — QA Certification, Performance Profiling & Release Packaging *(Week 7)*
- **Goal:** Full Windows 10/11 QA pass (multi-DPI, multi-monitor, auto-hide taskbar, fullscreen app compatibility, idle RAM/CPU profiling, save corruption resilience) + Steam Demo & Release ZIP/MSIXVC build pipeline.
- **Owners:** SENTINEL (QA Certification), PHOENIX (Build, Packaging & Release).

---

## 6. Mandatory TPD Workflow & Quality Gates

1. **Requirement -> Spec & Architecture:** ATLAS coordinates **NOVA** (Commercial GDD) and **ORION** (Technical Architecture & Panoramic Overlay Shell).
2. **Review Gate 1:** ATLAS verifies Spec + Architecture alignment before engineering & art production.
3. **Implementation & Art:** **CIPHER** implements gameplay/UI systems on ORION's modular shell; **PIXEL** produces crisp layered panoramic sprites, locomotives/carriages, NPCs, props, and postcards.
4. **Narrative Polish:** **MUSE** authors & integrates all English copy, event dialogues, contracts, and postcard lore.
5. **QA Gate 2:** **SENTINEL** executes Windows desktop test matrix (focus, multi-zone passthrough, DPI/multi-monitor, gameplay loop, save/load, performance) and signs off Pass/Fail.
6. **Release Gate 3:** **PHOENIX** builds verified Windows x64 candidate/release packages (ZIP + SHA-256 + GDK/MSIXVC readiness) from the QA-approved commit.
