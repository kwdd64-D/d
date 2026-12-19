<summary><h1>8. Host / Substrate Boundary & Host ABI</h1></summary>

<table width="100%">
  <thead>
    <tr>
      <th align="center" colspan="4"><i>Details</i></th>
    </tr>
    <tr>
      <th align="left" width="10%">Date</th>
      <th align="left" width="20%">Version</th>
      <th align="left" width="20%">Author</th>
      <th align="left" width="50%">Project & File Location</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td>12/18/26</td>
      <td>0.2.1</td>
      <td>( )</td>
      <td>d\foundation\d_architecture\implementation_standards\host_substrate_abi.md</td>
    </tr>
  </tbody>
</table>

- **Boundary Separation:** Isolate OS/firmware interfaces (Win32 `HWND`, window classes, message pump, `StretchDIBits`; UEFI `EFI_SYSTEM_TABLE`, `EFI_BOOT_SERVICES`, GOP, `SimpleFileSystem`, `SimpleTextInputEx`) inside dedicated adapters (`win64_host.inc`, `uefi_host.inc`, plus `*_data.inc`/`*_bss.inc`). Shared logic and the Machine core operate only on defined structures, raw buffers, and abstract action codes (`HOST_KEY_*`). The Windows path is a temporary external test host shim only; it is not the Machine core and its services are not Machine capabilities. The host-to-Machine contract must contain zero Windows-specific concepts so that Windows and UEFI can each host the Machine without requiring Machine modifications. Machine core logic and cartridges contain zero Win32 API calls, zero text/string engines, and assemble as position-independent flat 64-bit binaries.

- **Four-Procedure Host ABI (`contracts/host_abi.inc` & `contracts/keys.inc`):**

  1. `HostGetPrimaryBounds(area)` — populates `AREA_X`, `AREA_Y`, `AREA_W`, `AREA_H` from monitor bounds or UEFI GOP mode info.
  2. `HostCreate(area, buffer)` — binds an optional top-down 32-bpp BGRA linear framebuffer (or GOP `FrameBufferBase` / `PixelsPerScanLine`) for use by an observation cartridge when present. Framebuffer binding is not a Machine capability.
  3. `HostRun()` — pumps input, tracks modifier/toggle states (Shift, Ctrl, Caps Lock, Scroll Lock), translates platform events into canonical `KEY_*` identities (`KEY_ESCAPE = 27`, `KEY_SHIFT = 16`, `KEY_CONTROL = 17`, `KEY_CAPITAL = 20`, `KEY_SCROLL = 145`), invokes `AppOnKey(key_code)`, and performs blitting only when an observation cartridge is active and `HOST_KEY_REDRAW` is signaled.
  4. `HostClose()` — performs host cleanup and returns to entry.

  - Host action codes: `HOST_KEY_IGNORED = 0`, `HOST_KEY_REDRAW = 1`, `HOST_KEY_DONE = 2`.

The Machine core is strictly headless. Framebuffer binding and blitting are optional observation-host services used only when an observation cartridge is active. The Machine core must operate cleanly with zero human observation cartridges loaded and must produce identical results under identical inputs regardless of which host shim is present and whether any observation cartridge is loaded.
