<p align="center">
  <img src="assets/logo.png" width="110" alt="EpicZone Toolbox logo">
</p>

<h1 align="center">EPICZONE TOOLBOX &lt;3</h1>

<p align="center">
  <b>Windows tweaks, debloat, driver checks, app installs and handy tools &mdash; in one app.</b>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Windows-10%20%7C%2011-0078D6?logo=windows&logoColor=white" alt="Windows 10 | 11">
  <img src="https://img.shields.io/badge/Version-1.3-9b59ff" alt="v1.3">
  <img src="https://img.shields.io/badge/PowerShell-5.1-5391FE?logo=powershell&logoColor=white" alt="PowerShell 5.1">
  <img src="https://img.shields.io/badge/Runs%20as-Administrator-9b59ff" alt="Runs as administrator">
  <img src="https://img.shields.io/badge/Installer-.exe-ffd24f" alt="Installer exe">
</p>

---

## 🚀 Quick start

Open **PowerShell** and paste one line:

```powershell
irm "https://raw.githubusercontent.com/WindowsTools2077/Epiczone_Toolbox/main/run.ps1" | iex
```
OR

```powershell
irm "https://tinyurl.com/EpiczoneTool" | iex
```

It downloads the newest version, asks for administrator rights once and opens the toolbox on top of all windows.

### 💿 Or install it like a normal app

1. Download **`EpicZoneToolbox_Setup.exe`** from the [Releases](../../releases) page.
2. Run it, **type or pick the install folder** (default `C:\Program Files\EpicZoneToolbox`), press **INSTALL**.
3. It adds a **Start Menu** and a **Desktop** shortcut.
4. The app is a real **`EpicZoneToolbox.exe`**, so it shows its own icon on the taskbar and you can **pin it**.
5. **Uninstall** removes the app *and* everything the toolbox put on the PC (uploaders, Genshin skipper, download cache, right-click and startup entries).

> Windows SmartScreen may warn about a new unsigned file: click **More info → Run anyway**.

### 📄 Or run the script by hand

Download `EpicZoneToolbox.ps1`, right-click it → **Run with PowerShell**.

---

## 🔥 Epic Playbook :3

> **One click, about 10 minutes: a stock Windows drops from ~166 running processes to ~80 and uses about 1 GB less RAM.**
> *(Measured on a fresh Windows install. Your numbers depend on your PC and drivers.)*

| | Stock Windows | After the Playbook |
|---|:--:|:--:|
| Running processes | ~166 | **~80** |
| RAM used at idle | baseline | **about -1 GB** |
| Time to apply | - | **~10 min** |

**What it does:** Recommended tweaks, strict privacy, **Optimized Services**, Fast Shutdown / Fast Boot, Start-menu clean-up, instant switches, classic mouse / keyboard tweaks, black theme, NVIDIA no-VRR profile (NVIDIA GPUs only), bloat-app removal and a clean taskbar. A live `Applying` window shows the step (1/10...) and the percentage.

**Safe by design:**
- ✅ **Sign-in keeps working** (Microsoft account and local account)
- ✅ **Nothing is deleted for good**: services are only set to disabled and policies are plain registry values, so you can switch everything back on later with the toolbox or by hand in **regedit** / `services.msc`
- ✅ A **restore point** is created first
- ✅ Clipboard history is left enabled
- ⚠️ Save your work first: Explorer restarts at the end and you can reboot right away (10 s countdown) or later

---

## ✨ What is inside

| | Tab | What it does |
|:--:|---|---|
| 🏠 | **HOME** | Fast live dashboard: flat CPU / RAM bars, compact hardware card, drives with `<` `>` pager, quick actions |
| 🌐 | **NETWORK** | Network tweaks with a one-click **reset to stock**, **random hardware address** switch, **saved Wi-Fi passwords** viewer |
| 🖱️ | **MOUSE** | Mouse tweaks |
| ⌨️ | **KEYBOARD** | Keyboard tweaks (sticky keys / filter keys popups and more) |
| 🪟 | **WINDOWS** | Gaming, processor, background, Windows Update, security, theme and Explorer tweaks, **Optimized Services**, **Fast Shutdown / Fast Boot**, **Debloat**, **Edge remover**, NVIDIA profile import |
| 🤖 | **AI TWEAKER** | **Epic Playbook** (one click full setup, ~166 → ~80 processes) and **QCM** (quick questions, applies only what fits you) |
| 🚦 | **STARTUP** | Startup apps and scheduled tasks with instant on/off checkboxes |
| 🎁 | **TWITCH** | Giveaway: read chat names (anonymous, read-only) |
| 📦 | **DOWNLOAD** | Install apps with a queue, **live MB/s**, parallel direct downloads, update check, GPU driver checks (NVIDIA / Intel / AMD), live search |
| 🗑️ | **UNINSTALL** | Remove normal programs and Windows (UWP) apps, **RECOMMENDED** button for bloat, Norton / McAfee and OEM trial software |
| 🎮 | **GPU ASSIGN** | Choose which graphics card each app uses |
| 🧰 | **TOOLS** | Right-click helpers, win+r shortcuts, Arabic paste, Genshin skipper, **Desktop Shelf**, external scripts |

<details>
<summary><b>🤖 AI TWEAKER in detail</b></summary>

<br>

- **EPIC PLAYBOOK**: applies the Recommended tweaks, strict privacy, Start-menu clean-up, instant switches, classic mouse / keyboard tweaks, black theme, NVIDIA no-VRR profile (NVIDIA GPUs only) and removes bloat apps. A progress window shows `Applying` with a step counter (1/10...) and a smooth percentage, Explorer restarts at the end and you can reboot (10 s countdown) or do it later.
- **QCM**: a few fast yes / no questions in random order (night work, big text, OLED, old Windows 10 look, photo / video work, smooth feel, clean Explorer). **Nothing is applied until the last answer.**
- Not everything is undoable in one click: save your work first.

</details>

<details>
<summary><b>🪟 WINDOWS tab in detail</b></summary>

<br>

- **Tick-box tweaks** &rarr; apply with **RUN SELECTED**, revert with **UNDO SELECTED**
- **Instant switches** (applied the moment you click), grouped by topic:
  - 🎮 **Gaming**: Game Mode, Xbox Game Bar, Fullscreen Optimizations, windowed-game optimizations, Variable Refresh Rate, Hardware GPU Scheduling (HAGS), MPO, GPU priority
  - ⚙️ **Processor**: System responsiveness, CPU priority for gaming, Ultimate Performance plan
  - 🔔 **Background**: toast notifications, background apps, Fast Startup, Security & Maintenance notifications
  - 🔄 **Windows Update**: block driver installs, pause updates until 2050
  - 🔒 **Security**: UAC level, Defender real-time protection
  - 🎨 **Theme / Explorer**: black theme, smooth visuals, show file extensions, **New file** entries (.bat / .ps1 / .vbs), enhanced pointer precision, taskbar search, "Learn about this picture" icon
- 🧹 **Debloat** in three levels (**Standard / Strict / Advanced**). A **restore point is created first**.
- 🟦 **Microsoft Edge remover**
- 🟩 **NVIDIA GPU profile**: imports a `.nip` profile with NVIDIA Profile Inspector.

</details>

<details>
<summary><b>🧰 TOOLS tab in detail</b></summary>

<br>

- 🪟 **Window Transparency**: pick which programs get see-through windows
- 🚀 **Easy Upload** (right-click any file): BuzzHeavier, Gofile, ZeroFS. The fast pop-up opens instantly; **several files open in one compact window** with a pause button each. Window size **100% / 125% / 150%**.
- 📁 **Add to a folder** (right-click): select files, type a name, they are moved into a new folder. The popup opens instantly.
- 📋 **Pastebin uploader**: right-click a text file → instant popup (background host). Optional account login, API key and password boxes with a show / hide eye.
- 🔤 **Arabic Paste**: for old apps that cannot shape Arabic text (old Photoshop...). Copy, press the shortcut, paste. Starts silently through a small generated `.exe` (no PowerShell window).
- ⚔️ **Genshin Story Skipper**: press the trigger key in Genshin Impact, put the cursor on the dialogue choices and it auto-clicks. Stop with the same key, left/right click, Shift or Alt. Gets its own tray icon and a desktop shortcut.
- 🔗 **External scripts** (open in their own PowerShell window, hover a button to see what it does):
  - **CTT Tweaks** and **CTT Experimental** (WinUtil)
  - **Win11Debloat**
  - **Scoop** (runs as normal user, not admin)
  - **Microsoft Activation Scripts**

</details>

<details>
<summary><b>🗂️ Desktop Shelf in detail (new)</b></summary>

<br>

- A slim **handle on the edge of your screen**: hover it and the shelf slides out. Drop files or folders in, drag them out later, remove one with the small red **x**, or press **Clear**
- `Ctrl+V` pastes copied files and pictures while the mouse is over it
- **Hold the top bar and slide it** to the left or right edge of any monitor. It snaps to the nearer side and remembers where you left it
- **Hides itself** while a game, video or `F11` browser is full screen
- Rounded-square tiles with big, sharp icons. Pictures, videos and PDFs show a real **thumbnail**; zip / 7z / js and other types get the icon Windows uses for them
- **Hold right-click on a picture or `.ico`** to zoom it, mouse wheel zooms more
- Accent colour swatches change the shelf live
- Settings: **Shelf size** `100% / 125% / 150%`, **Tray thickness** `1-3`, **Handle thickness** `1-3`, **Open delay** (ms), **Corner roundness** `0-100`
- A desktop shortcut is made when you switch it on; the refresh arrow next to the toggle rebuilds it
- Built on your PC as a small `EpicZoneShelf.exe` (no PowerShell process) and rebuilds itself when the toolbox is newer

</details>

<details>
<summary><b>🎛️ App features</b></summary>

<br>

- 🎨 Themes (**Nothing OS** by default, Original, AMOLED, Vice City...), **Performance mode** on by default and a left sidebar with colored icons, a **sliding indicator bar** and an option to shrink to icons only
- 📌 **Pin on top** of all windows, app **scale**, tray icon and *minimize to tray*
- 🔄 **Update check** with a fast pop-up, version label in the corner
- 🌀 Instant splash screen, smooth scrolling, cached hardware info and window size for a faster start, compiled helpers cached as `.dll`
- ↘️ Easy resize handles (corner + edges) inside the window in both modes
- 🧵 Heavy work runs in the background, so the window never freezes
- ✅ Downloads are checked with **SHA-256** and saved in a locked-down folder

</details>

---

## 🆕 What's new in 1.3

<details open>
<summary><b>Changelog since 1.2</b></summary>

<br>

**Desktop Shelf** (new, Tools tab)
- Edge handle + slide-out shelf, drag files in and out, `Ctrl+V` paste, move left / right with snap, hides in full screen
- Big sharp icons, real thumbnails, right-click-hold zoom on pictures / `.ico`
- Settings for size, tray / handle thickness, open delay and roundness

**Easy Execute**
- Helper programs are compiled on your PC (fewer Defender alerts); short names `pow`, `cmd`, `reg`, `serv`, `tsk`, `msc`, `epic` with Admin / Limited choice


</details>

## 🕘 Older: 1.2

<details>
<summary><b>Changelog since 1.1</b></summary>

<br>

**Home**
- Flat, lightweight CPU / RAM bars (amber / red when high), compact hardware card
- Drives shown one at a time with `<` / `>`
- Hardware info cached on disk and shown instantly on next start

**Windows tab**
- New toggles: **Optimized Services**, **Fast Shutdown**, **Fast Boot**
- Included in **RECOMMENDED** (with a skip popup for the toggles) and in the Playbook

**Playbook / QCM**
- `Applying` window with step counter and smooth percentage, red **Not yet** / green **Let's go** buttons
- Faster Strict debloat, no hosts-file writes (no Defender alerts), clipboard history kept on
- Taskbar cleared and Start menu cleaned at the end; QCM "ready" popup

**Uninstall / Downloads / Tools**
- UWP apps listed again, Paint / Camera / Family in RECOMMENDED, popup to remove Start shortcuts
- Smoother live download speed
- Arabic Paste starts silently, generated tool `.exe` files get icons and v1.2 info
- Genshin skipper and Pastebin no longer added to startup on install

**App**
- Defaults: left sidebar, Nothing OS theme, Performance mode
- Easier window resizing in both modes; clear resize arrow in Performance mode
- **Clean Windows junk** no longer touches app caches
- Lower RAM use when leaving tabs; faster start (window height + compiled helpers cached)

</details>

---

## 📋 Requirements

- 🪟 Windows **10 or 11**
- 🟦 **Windows PowerShell 5.1** (already built into Windows)
- 🔑 **Administrator** rights (the app asks by itself)
- 🌍 Internet only for downloads, driver checks and the one-line start

---

## 🛡️ Good to know

- Many tweaks change Windows settings. **Read what you tick**, and keep the restore point option on before a debloat.
- Tweaks from the tick-box list can be reverted with **UNDO SELECTED**.
- The external scripts in **TOOLS** (and the Edge remover) are third-party projects that run straight from the internet. Only run what you trust.
- Use everything at your own risk.

---

## 🗂️ Files in this repo

| File | Purpose |
|---|---|
| `EpicZoneToolbox.ps1` | The app itself |
| `run.ps1` | The one-line launcher used by `irm ... \| iex` |
| `EpicZoneToolbox.exe` | Launcher that runs the app as its own taskbar app |
| `EpicZoneToolbox_Setup.exe` | Installer (choose folder + shortcuts + uninstall entry) |
| `EpicZoneShelf.exe` | Desktop Shelf, built on your PC the first time you switch it on |
| `assets/` | Logo and profile picture |

---

## 🗑️ Uninstall

**Settings → Apps → Installed apps → EPICZONE TOOLBOX &lt;3 → Uninstall**, or run the setup again and press **UNINSTALL**.

---

## ❤️ Credits

Third-party tools launched from **TOOLS**:
[Chris Titus WinUtil](https://christitus.com) · [Win11Debloat](https://github.com/Raphire/Win11Debloat) · [Scoop](https://scoop.sh) · [Microsoft Activation Scripts](https://github.com/massgravel/Microsoft-Activation-Scripts) · [EdgeRemover](https://github.com/he3als/EdgeRemover)

---


<h3 align="center">Made by EpicZone</h3>

<p align="center">If the toolbox helped you, a ⭐ on the repo means a lot. Want to support it?</p>

<p align="center">
  <a href="https://www.paypal.com/paypalme/epiczone3"><img src="https://img.shields.io/badge/Donate-PayPal-00457C?logo=paypal&logoColor=white" alt="Donate with PayPal"></a>
</p>

<p align="center"><b>Solana (SOL)</b><br><code>38p1ndE7ScoZmDj66iPVFH5aL6A367uCgpRhzcnqJkqm</code></p>

<p align="center"><sub>EPICZONE TOOLBOX &lt;3 &mdash; thank you &lt;3</sub></p>
