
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
      <td>12/14/26</td>
      <td>0.1.0</td>
      <td>( )</td>
      <td>d\foundation\d_architecture\implementation_standards\host_substrate_abi.md</td>
    </tr>
  </tbody>
</table>

- **Boundary Separation:** Isolate OS/firmware interfaces (Win32 `HWND`, window classes, message pump, `StretchDIBits`; UEFI `EFI_SYSTEM_TABLE`, `EFI_BOOT_SERVICES`, GOP, `SimpleFileSystem`, `SimpleTextInputEx`) inside dedicated adapters (`win64_host.inc`, `uefi_host.inc`, plus `*_data.inc`/`*_bss.inc`). Shared logic operates only on defined structures, raw buffers, and abstract action codes (`HOST_KEY_*`). *(CLARITY NEEDED: Distinguish host-independence from hardware-architecture independence.)*

- **Four-Procedure Host ABI (`contracts/host_abi.inc` & `contracts/keys.inc`):**

  1. `HostGetPrimaryBounds(area)` — populates `AREA_X`, `AREA_Y`, `AREA_W`, `AREA_H` from monitor bounds or UEFI GOP mode info.
  2. `HostCreate(area, buffer, title)` — binds the top-down `0xAARRGGBB` 32-bpp linear framebuffer (or GOP `FrameBufferBase` / `PixelsPerScanLine`).
  3. `HostRun()` — pumps input, tracks modifier/toggle states (Shift, Ctrl, Caps Lock, Scroll Lock), translates platform events into canonical `KEY_*` identities (`KEY_ESCAPE = 0x1B`, `KEY_SHIFT = 0x10`, `KEY_CONTROL = 0x11`, `KEY_CAPITAL = 0x14`, `KEY_SCROLL = 0x91`), invokes `AppOnKey(key_code)`, and blits on `HOST_KEY_REDRAW`.
  4. `HostClose()` — performs host cleanup and returns to entry.

  - Host action codes: `HOST_KEY_IGNORED = 0`, `HOST_KEY_REDRAW = 1`, `HOST_KEY_DONE = 2`. *(CLARITY NEEDED: Confirm whether this ABI is graphical-specific vs. universal, and clarify pixel-format conversion rules.)*