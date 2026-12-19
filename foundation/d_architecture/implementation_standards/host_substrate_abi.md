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
      <td>0.2.2</td>
      <td>( )</td>
      <td>d\foundation\d_architecture\implementation_standards\host_substrate_abi.md</td>
    </tr>
  </tbody>
</table>

- **Boundary Separation:** Isolate OS/firmware interfaces inside dedicated adapters. Shared logic and the Machine core operate only on defined structures, raw buffers, and abstract action codes. The Windows path is a temporary external test host shim only; it is not the Machine core. The host-to-Machine contract contains zero Windows-specific concepts. Machine core logic and cartridges contain zero Win32 API calls, zero text/string engines, and assemble as position-independent flat 64-bit binaries.

- **Core Execution Substrate Contract** (required for headless Machine operation; exact primitives deferred to `d_architecture`):
  - Clock/tick source
  - Raw integer bitstream input
  - State retention
  - Operates completely headless with zero display, zero keyboard, and zero application callbacks.

- **Optional Observation Host Contract** (`contracts/host_abi.inc` & `contracts/keys.inc`) — consumed ONLY when an observation cartridge is loaded:

  1. `HostGetPrimaryBounds(area)` — populates `AREA_X`, `AREA_Y`, `AREA_W`, `AREA_H` from monitor bounds or UEFI GOP mode info.
  2. `HostCreate(area, buffer)` — binds an optional top-down 32-bpp BGRA linear framebuffer for use by an observation cartridge when present. Framebuffer binding is not a Machine capability.
  3. `HostRun()` — pumps input, tracks modifier/toggle states, translates platform events into canonical `KEY_*` identities (`KEY_ESCAPE = 27`, `KEY_SHIFT = 16`, `KEY_CONTROL = 17`, `KEY_CAPITAL = 20`, `KEY_SCROLL = 145`), invokes `AppOnKey(key_code)`, and performs blitting only when an observation cartridge is active and `HOST_KEY_REDRAW` is signaled.
  4. `HostClose()` — performs host cleanup and returns to entry.

  - Host action codes: `HOST_KEY_IGNORED = 0`, `HOST_KEY_REDRAW = 1`, `HOST_KEY_DONE = 2`.

The Machine core is strictly headless and does not depend on the Optional Observation Host Contract to execute. Framebuffer binding and blitting are optional observation-host services used only when an observation cartridge is active. The Machine core must operate cleanly with zero human observation cartridges loaded and must produce identical results under identical inputs regardless of which conforming host shim is present under identical Machine input conditions and whether any observation cartridge is loaded.
