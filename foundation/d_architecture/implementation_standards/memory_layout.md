<summary><h1>7. Single-Owner Sections & Memory Layout</h1></summary>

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
      <td>0.2.0</td>
      <td>( )</td>
      <td>d\foundation\d_architecture\implementation_standards\memory_layout.md</td>
    </tr>
  </tbody>
</table>

# 7.1 Section Ownership & `.inc` Role Split

- Only the top-level entry file for a host shim (`.asm` / `.fasm`) declares PE/COFF sections (`.text`, `.data`, `.bss`, and `.idata` for Windows or `.reloc` for UEFI) and controls include order.
- Machine core logic and cartridges assemble as position-independent flat 64-bit binaries (`.bin`) with zero section directives and zero external libraries.
- Every included `.inc` file contains **zero section directives** and follows a strict role split:
  - `*_const.inc` or files under `contracts/` — constants and record offsets only (zero bytes emitted)
  - `*_data.inc` — initialized data only
  - `*_bss.inc` — uninitialized or zero-filled reservations only (`rb` / `dq ?`)
  - `*.inc` — executable code only

# 7.2 Zero-Filled Storage in `.bss`

- Zero-filled buffers and pools belong in `.bss` where supported by the target host loader, reducing on-disk image size for host shims.
- *(CLARITY NEEDED: Verify exact loader/image `.bss` handling and section alignment across host formats. This does not apply to flat Machine `.bin` cartridges.)*

# 7.3 Standard Host Shim Entry Template

```fasm
; 1. Constants & record offsets only (zero bytes emitted)
include '../contracts/spatial.inc'
include '../contracts/keys.inc'

; 2. Initialized data (single '.data' section) — host shim only
section '.data' data readable writeable
    ; Top-level state + *_data.inc includes

; 3. Zero-initialized pools (single '.bss' section -> 0 bytes on disk) — host shim only
section '.bss' data readable writeable
    ; *_bss.inc includes

; 4. Executable code (single '.text' section) — host shim only
section '.text' code readable executable
    ; Host adapter includes only
    ; Observation cartridges are loaded at runtime into a cartridge slot; they are not statically compiled into the host shim
    ; Entry point

; 5. Target-specific sections — host shim only
; Windows: section '.idata' import data readable
; UEFI:    section '.reloc' fixups data discardable
```
Note: For minimal host shims, collapsing .data, .text, .idata, and trailing .bss into a single flat PE section can eliminate 512-byte section alignment padding. This requires FASM output verification and remains optional.

