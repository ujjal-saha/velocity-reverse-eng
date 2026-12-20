# Phase 2 Read-Only Static Code Audit Report

- **Target Assemblies:** `Velocity/VelocityApi.dll`, `Velocity/VelocityLite.dll`
- **Decompiler Used:** `ilspycmd` `11.3.0.10298` (`C:\Users\ujjal\.dotnet\tools\ilspycmd.cmd`)
- **Decompilation Outputs:** `decompiled/VelocityApi/`, `decompiled/VelocityLite/`
- **Execution Policy:** Strict read-only static analysis; no binaries or DLLs inside `Velocity/` were executed or dynamically loaded.

---

## 1. Decompiled C# Files Created (28 `.cs` files)

### `decompiled/VelocityApi/` (6 `.cs` files)
- `decompiled/VelocityApi/AESEncryption.cs` (10,136 bytes)
- `decompiled/VelocityApi/coms/NamedPipes.cs` (1,448 bytes)
- `decompiled/VelocityApi/Properties/AssemblyInfo.cs` (529 bytes)
- `decompiled/VelocityApi/VelocityAPI/DownloadUrlData.cs` (171 bytes)
- `decompiled/VelocityApi/VelocityAPI/VelAPI.cs` (10,665 bytes)
- `decompiled/VelocityApi/VelocityAPI/VelocityStates.cs` (156 bytes)

### `decompiled/VelocityLite/` (22 `.cs` files)
- `decompiled/VelocityLite/Properties/AssemblyInfo.cs` (847 bytes)
- `decompiled/VelocityLite/VelocityLite/AnimatedTabPanel.cs` (2,499 bytes)
- `decompiled/VelocityLite/VelocityLite/App.xaml.cs` (1,453 bytes)
- `decompiled/VelocityLite/VelocityLite/BoolToVisibilityConverter.cs` (644 bytes)
- `decompiled/VelocityLite/VelocityLite/CategoryComparer.cs` (778 bytes)
- `decompiled/VelocityLite/VelocityLite/CategoryOrderConverter.cs` (768 bytes)
- `decompiled/VelocityLite/VelocityLite/EditorTabControl.cs` (433 bytes)
- `decompiled/VelocityLite/VelocityLite/IsRootConverter.cs` (631 bytes)
- `decompiled/VelocityLite/VelocityLite/MainWindow.xaml.cs` (110,164 bytes)
- `decompiled/VelocityLite/VelocityLite/NullToVisibilityConverter.cs` (509 bytes)
- `decompiled/VelocityLite/VelocityLite/Velocity_Decrypt.cs` (1,086 bytes)
- `decompiled/VelocityLite/VelocityLite.Controls/DefenderControl.cs` (3,931 bytes)
- `decompiled/VelocityLite/VelocityLite.Controls/DialogResult.cs` (88 bytes)
- `decompiled/VelocityLite/VelocityLite.Controls/ErrorMessageBox.xaml.cs` (7,779 bytes)
- `decompiled/VelocityLite/VelocityLite.Controls/Logger.cs` (1,106 bytes)
- `decompiled/VelocityLite/VelocityLite.Controls/MessageBoxStandard.xaml.cs` (5,327 bytes)
- `decompiled/VelocityLite/VelocityLite.Controls/MonacoEditorPool.cs` (1,790 bytes)
- `decompiled/VelocityLite/VelocityLite.Controls/NotificationControl.xaml.cs` (4,849 bytes)
- `decompiled/VelocityLite/VelocityLite.Controls/NotificationOverlayWindow.xaml.cs` (1,397 bytes)
- `decompiled/VelocityLite/VelocityLite.Controls/TabSessionManager.cs` (1,349 bytes)
- `decompiled/VelocityLite/VelocityLite.Controls/Types.cs` (103 bytes)
- `decompiled/VelocityLite/VelocityLite.Controls/WebViewAPI.cs` (3,730 bytes)

---

## 2. Embedded Resources Analysis (Why `VelocityLite.dll` is 19.46 MB / 7.86 Entropy)

- **`Velocity/VelocityApi.dll`:** CLR `ResourcesSize = 0` bytes (`MetaDataSize = 13,272` bytes). No embedded resources.
- **`Velocity/VelocityLite.dll`:** Total size `19,463,168` bytes; CLR Manifest Resources (`ResourcesRVA = 0x2a630`) account for **`19,218,880` bytes (98.7%)**, which extract to `105` non-source files totaling `19,206,452` bytes.
- **Root Cause of High Size & 7.86 Entropy:** The `.text` section stores large compressed PNG splash images, TrueType fonts, UI icons, and a compressed ZIP archive of the Monaco Editor (`VelocityLite.Monaco_Editor.zip`). Deflate-compressed PNGs and ZIP payloads naturally exhibit Shannon entropy near ~7.9+, explaining the `7.8596` `.text` entropy.

### Top 15 Largest Embedded Resources in `VelocityLite.dll`

| Resource Name | Size (bytes) | Type | Magic Bytes (Hex) | Flag |
|---|---:|---|---|---|
| `resource/splash/night.png` | 3,174,856 | PNG image | `89504e470d0a1a0a` | Benign asset |
| `VelocityLite.Monaco_Editor.zip` | 3,034,204 | ZIP archive | `504b030414000000` | **Archive** (39 Monaco web files: `.js`, `.map`, `.css`, `Index.html`, `README.md`; no binaries/scripts) |
| `resource/splash/evening.png` | 2,782,023 | PNG image | `89504e470d0a1a0a` | Benign asset |
| `resource/splash/afternoon.png` | 2,709,094 | PNG image | `89504e470d0a1a0a` | Benign asset |
| `resource/splash/moring.png` | 2,288,966 | PNG image | `89504e470d0a1a0a` | Benign asset |
| `resource/fonts/inter-italic-variablefont_opsz_wght.ttf` | 904,532 | TrueType Font | `0001000000150100` | Benign asset |
| `resource/fonts/inter-variablefont_opsz_wght.ttf` | 874,708 | TrueType Font | `0001000000150100` | Benign asset |
| `resource/fonts/segoe_fluent_icons.ttf` | 408,752 | TrueType Font | `00010000000d0080` | Benign asset |
| `resource/vel/vel_meteor-hq.png` | 230,152 | PNG image | `89504e470d0a1a0a` | Benign asset |
| `resource/fonts/jetbrainsmono-extrabold-italic.ttf` | 145,672 | TrueType Font | `0001000000120100` | Benign asset |
| `resource/fonts/jetbrainsmono-bold-italic.ttf` | 145,004 | TrueType Font | `0001000000120100` | Benign asset |
| `resource/fonts/jetbrainsmono-medium-italic.ttf` | 144,528 | TrueType Font | `0001000000120100` | Benign asset |
| `resource/vel/vel_meteor.png` | 142,346 | PNG image | `89504e470d0a1a0a` | Benign asset |
| `resource/fonts/jetbrainsmono-italic.ttf` | 141,572 | TrueType Font | `0001000000120100` | Benign asset |
| `resource/fonts/jetbrainsmono-extrabold.ttf` | 139,168 | TrueType Font | `0001000000120100` | Benign asset |

### Executable / Archive / DLL / Script Resource Flagging
- **Executables (`.exe`), DLLs (`.dll`), or Windows scripts (`.ps1`/`.bat`/`.cmd`/`.vbs`):** **NONE** (`0` found in top-level resources or inside `VelocityLite.Monaco_Editor.zip`).
- **Archives:** `VelocityLite.Monaco_Editor.zip` (`3,034,204` bytes, `14,663,189` bytes uncompressed across `39` entries: `16` `.js`, `13` `.map`, `2` `.css`, `1` `Index.html`, `1` `.md`, `6` directories). Extracted on first run by `MainWindow.EnsureMonacoEditorExtracted()` (`MainWindow.xaml.cs:3413-3446`) into `%LOCALAPPDATA%\Velocity Ui\Monaco Editor`.

---

## 3. Code Audit Findings

### (a) Execution Flow: Startup, `VelocityApi`, `Decompiler.exe`, and `erto3e4rortoergn.exe`

1. **WPF Startup (`App.xaml` -> `App.xaml.cs` -> `MainWindow`):**
   - `App.xaml:2` specifies `StartupUri="MainWindow.xaml"`.
   - `App.OnStartup` (`App.xaml.cs:12-21`) registers global exception handlers and shows `NotificationOverlayWindow`.
   - `MainWindow` constructor (`MainWindow.xaml.cs:364,450-470`) instantiates `private VelAPI velocityApi = new VelAPI();`, loads `%APPDATA%\Velocity Ui\config.json`, and attaches `MainWindow_Loaded`.

2. **Initialization & `Decompiler.exe` Launch (`MainWindow_Loaded` -> `VelAPI.StartCommunication`):**
   - `MainWindow_Loaded` (`MainWindow.xaml.cs:1246-1255`) calls `await DefenderControl.CheckAndWarnAsync()`, `StartVersionCheckTimer()`, and `velocityApi.StartCommunication()`.
   - `VelAPI.StartCommunication()` (`decompiled/VelocityApi/VelocityAPI/VelAPI.cs:233-316`):
     1. Creates subdirectories `Bin`, `AutoExec`, `Workspace`, and `Scripts` in the current working directory.
     2. Calls `AutoUpdate()` (synchronously via `.Result` on `HttpClient`) which can overwrite `Bin\erto3e4rortoergn.exe` and `Bin\Decompiler.exe` (see Section 3c).
     3. Kills any existing tracked `decompilerProcess` (`StopCommunication()`), then launches `Bin\Decompiler.exe` hidden with redirected `stdin`/`stdout`/`stderr` and **no CLI arguments**:
        ```csharp
        // decompiled/VelocityApi/VelocityAPI/VelAPI.cs:270-278
        decompilerProcess = new Process();
        decompilerProcess.StartInfo.FileName = "Bin\\Decompiler.exe";
        decompilerProcess.StartInfo.UseShellExecute = false;
        decompilerProcess.EnableRaisingEvents = true;
        decompilerProcess.StartInfo.RedirectStandardError = true;
        decompilerProcess.StartInfo.RedirectStandardInput = true;
        decompilerProcess.StartInfo.RedirectStandardOutput = true;
        decompilerProcess.StartInfo.CreateNoWindow = true;
        decompilerProcess.Start();
        ```
     4. Starts a `100 ms` `System.Timers.Timer` (`CommunicationTimer`) that prunes exited PIDs from `injected_pids` and continuously pipes the Base64-encoded command `"setworkspacefolder: " + Directory.GetCurrentDirectory() + "\\Workspace"` to each injected PID via `NamedPipes.LuaPipe(...)`.

3. **Target Selection, `erto3e4rortoergn.exe` Injection, and Named-Pipe IPC:**
   - Target discovery polls `Process.GetProcessesByName("RobloxPlayerBeta")` (`MainWindow.xaml.cs:580,608`).
   - Injection is triggered either by `InjectButton_Click` (`MainWindow.xaml.cs:2529-2631`) or `StartAutoInjectWatcher()` (`MainWindow.xaml.cs:1731-1847`), both calling `await velocityApi.Attach(pid)`.
   - `VelAPI.Attach(int pid)` (`decompiled/VelocityApi/VelocityAPI/VelAPI.cs:349-377`) launches `Bin\erto3e4rortoergn.exe` passing **only the target Roblox PID as its command-line argument** (`Arguments = $"{pid}"`) and blocks via `.WaitForExit()`:
     ```csharp
     // decompiled/VelocityApi/VelocityAPI/VelAPI.cs:358-367
     Process.Start(new ProcessStartInfo
     {
         FileName = "Bin\\erto3e4rortoergn.exe",
         Arguments = $"{pid}",
         CreateNoWindow = false,
         UseShellExecute = false,
         RedirectStandardError = false,
         RedirectStandardOutput = false
     }).WaitForExit();
     injected_pids.Add(pid);
     ```
   - Script execution (`MainWindow.ExecuteButton_Click` at `2671` or tab context menu at `3252`) calls `velocityApi.Execute(script, pid)`, which Base64-encodes `script` and sends it over a Windows named pipe (`decompiled/VelocityApi/coms/NamedPipes.cs:12,40-66`):
     - **Pipe path:** `\\.\pipe\uoQcySKXSUxxJNpVQyatpHQwYoGfhcbh_<pid>`
     - **Direction:** `PipeDirection.Out`, written via `StreamWriter(..., Encoding.Default, 999999)`.
   - On shutdown (`MainWindow_Closing` at `1446-1447`), `velocityApi.StopCommunication()` and `KillDecompilerIfRunning()` terminate `Decompiler.exe`.

---

### (b) PowerShell / Windows Defender Logic

- **Exact Method:** `DefenderControl.GetDefenderStatusExternalAsync()` in `decompiled/VelocityLite/VelocityLite.Controls/DefenderControl.cs:29-102`:
  ```csharp
  // decompiled/VelocityLite/VelocityLite.Controls/DefenderControl.cs:42-50
  using Process process = Process.Start(new ProcessStartInfo
  {
      FileName = "powershell.exe",
      Arguments = "-NoProfile -NonInteractive -WindowStyle Hidden -Command \"Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass -Force; Import-Module ConfigDefender; $status = Get-MpComputerStatus; $prefs = Get-MpPreference; [PSCustomObject]@{ AMServiceEnabled = $status.AMServiceEnabled; AntispywareEnabled = $status.AntispywareEnabled; RealTimeProtectionEnabled = $status.RealTimeProtectionEnabled; NISEnabled = $status.NISEnabled; ExclusionPath = $prefs.ExclusionPath } | ConvertTo-Json -Depth 3\"",
      RedirectStandardOutput = true,
      RedirectStandardError = true,
      UseShellExecute = false,
      CreateNoWindow = true
  });
  ```
- **Assessment:** It **ONLY reads** Windows Defender status (`Get-MpComputerStatus`) and existing exclusion paths (`Get-MpPreference`). It **never** runs `Set-MpPreference`, `Add-MpPreference`, or any command to disable Defender or add exclusions. Instead, if `RealTimeProtectionEnabled == true` and `AppDomain.CurrentDomain.BaseDirectory` is not in `ExclusionPath`, `DefenderControl.ShowWarning()` (`lines 65-84`) displays an in-app UI dialog asking the user to manually add an exclusion or temporarily disable AV.

---

### (c) Network Endpoints & Auto-Updater

| Endpoint / URL | Source Location | Purpose & Behavior |
|---|---|---|
| `https://realvelocity.xyz/assets/download_links.json` | `VelAPI.AutoUpdate()` (`VelAPI.cs:20,84`) | Fetches JSON containing `{ "L1": "<b64>", "L2": "<b64>", "question": "<password>" }`. `L1` and `L2` are decrypted using `AESEncryption.Decrypt(cipher, question)` (AES-256-GCM + PBKDF2-SHA256 100k iterations via `bcrypt.dll`). |
| `https://realvelocity.xyz/assets/current_version.txt` | `VelAPI.AutoUpdate()` (`VelAPI.cs:18,123`) | Fetches remote version string and compares `result2 != text` against local `Bin\current_version.txt`. **If different, it deletes and downloads `Bin\erto3e4rortoergn.exe` (from decrypted `L2`) and `Bin\Decompiler.exe` (from decrypted `L1`)**, overwriting both binaries on disk before `StartCommunication()` launches `Decompiler.exe` and `Attach()` launches `erto3e4rortoergn.exe`. |
| `https://realvelocity.xyz/status.json` | `MainWindow.CheckVersionAsync()` (`491`) & `LoadChangelogAsync()` (`1108`) | Polled every 60s (`_versionCheckTimer`) and on startup to display `currentVelocityVersion` and `changeLog`. |
| `wss://realvelocity.xyz/socket/global_announcement` | `MainWindow.ListenForAnnouncementsAsync()` (`778`) | Persistent WebSocket receiving Base64-encoded JSON `{ Title, Body, Duration }` displayed as Windows toast notifications (`NotificationControl`). Note: `NotificationControl.SetDescriptionWithLinks` turns `[text](url)` markdown links into clickable hyperlinks invoking `Process.Start(UseShellExecute = true)`. |
| `https://realvelocity.xyz` & `https://discord.com/invite/velocityide` | `MainWindow.WebsiteButton_Click` (`1187`), `DiscordButton_Click` (`1182`), Settings Help (`2029,2050`) | Opened in default browser on explicit user button/dialog click. |
| `https://weao.xyz/api/status/exploits/<exploit>` & `https://rdd.weao.gg/?channel=LIVE&binaryType=WindowsPlayer&version=...` | `MainWindow.WriteSupportedRblxVersionAsync()` (`3014-3036`) | Queries WEAO API (`WEAO-3PService` User-Agent) for `rbxversion` and prints a clickable `rdd.weao.gg` hyperlink to the terminal. **Static check shows this method is currently unused (no callers in C# or XAML).** |
| `http://localhost:3000/` | `MonacoEditorPool.CreateEditorInstance()` (`MonacoEditorPool.cs:59`) | Unused editor pool class (`MonacoEditorPool` has no callers). Active tabs load local `file:///%LOCALAPPDATA%\Velocity Ui\Monaco Editor\index.html` instead (`MainWindow.xaml.cs:3066-3069`). |
| `https://gist.github.com/Azulezzz/18ff737f2d33c4fd1e448b082ae58549` | `Velocity_Decrypt.cs:11` (`NoteLeave`) | **Static string constant only** inside an unreferenced class (`Velocity_Decrypt`) containing developer notes left for reverse engineers/decompilers. **Never fetched over the network.** |

**Does it download and execute remote binaries automatically?**
**YES.** Inside `VelAPI.AutoUpdate()` (`VelAPI.cs:79-231`), called automatically on every startup by `VelAPI.StartCommunication()` (`VelAPI.cs:261`), whenever remote `current_version.txt` differs from local `Bin\current_version.txt` (or if `Bin\current_version.txt` is deleted/missing), `VelocityApi.dll` downloads two new `.exe` files from AES-GCM-decrypted URLs in `download_links.json` without signature/hash verification, writes them directly to `Bin\erto3e4rortoergn.exe` and `Bin\Decompiler.exe`, and `Velocity` subsequently executes `Bin\Decompiler.exe` automatically on startup and `Bin\erto3e4rortoergn.exe` on attach/auto-inject. (Also note `LoadBackgroundImageAsync` fetches user-configured `BgImgUrl` into an in-memory WPF `BitmapImage` or GIF stream.)

---

### (d) Malware / Info-Stealer Audit (Across All 28 `.cs` Files)

| Category | Result | Details |
|---|---|---|
| Browser folders / DBs (`Chrome`, `Edge`, `Brave`, `Login Data`, `Cookies`, `Local State`, `DPAPI`) | **Negative** | Only hits were `ChromeDrag` (window drag handler) and `window.chrome.webview.postMessage(...)` (WebView2 JS bridge). |
| Discord tokens / `leveldb` | **Negative** | Only `CancellationTokenSource`, `CancellationToken`, and UI Discord server invite links (`discord.com/invite/velocityide`). |
| Roblox `.ROBLOSECURITY` cookies | **Negative** | `0` hits. |
| Crypto wallets | **Negative** | `0` hits. |
| Clipboard hijacking / Keylogging / Screenshots | **Negative (legitimate UI copy only)** | `Clipboard.SetText` is used solely in user-triggered copy buttons (`CopyTerminalOutput_Click` at `MainWindow.xaml.cs:2856` and `ErrorMessageBox.CopyButton_Click` at `159`). `SetWindowDisplayAffinity(..., WDA_EXCLUDEFROMCAPTURE)` (`MainWindow.xaml.cs:3682-3690`) is an optional anti-screen-capture toggle for the Velocity window itself. |
| Registry `Run` keys / Scheduled Tasks / Services | **Negative** | `0` hits (`Startup` matched only `OnStartup` / `"Startup Error"`). Persistence is limited to user config/tabs/logs under `%APPDATA%\Velocity Ui\` and `%LOCALAPPDATA%\Velocity Ui\`. |
| Discord / Telegram webhooks | **Negative** | `0` hits. |

**Conclusion for Managed Layer (`VelocityLite.dll` & `VelocityApi.dll`):** Neither managed assembly contains credential-stealing, wallet-stealing, keylogging, or webhook-exfiltration code. However, `VelocityApi.dll` implements an **unauthenticated remote binary auto-updater** (fetching `Decompiler.exe` and `erto3e4rortoergn.exe` from AES-encrypted URLs on `realvelocity.xyz` with no cryptographic signature or SHA-256 verification), and `erto3e4rortoergn.exe` itself is **VMProtect-packed native x64 code** that cannot be audited from the managed layer alone.

---

## 4. WebView2 `History` Forensic Check

Read-only SQLite query (`mode=ro`) on `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/History`, table `urls`:

| `id` | `url` | `title` | `visit_count` | `typed_count` | `last_visit_time` (WebKit/Chrome ticks) |
|---:|---|---|---:|---:|---:|
| 1 | `file:///C:/Users/ujjal/AppData/Local/Velocity%20Ui/Monaco%20Editor/index.html` | *(empty)* | 4 | 4 | `13441974732952528` |

Only a single local Monaco Editor URL was recorded; no external browsing or exfiltration URLs appear in WebView2 history.
