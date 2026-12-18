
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
      <td>12/14/26</td>
      <td>0.1.0</td>
      <td>( )</td>
      <td>d\foundation\d_architecture\implementation_standards\memory_layout.md</td>
    </tr>
  </tbody>
</table>

# 7.1 Section Ownership & `.inc` Role Split

- Only the top-level entry file (`.asm` / `.fasm`) declares PE/COFF sections (`.text`, `.data`, `.bss`, and `.idata` for Windows or `.reloc` for UEFI) and controls include order.

- Every included `.inc` file contains **zero section directives** and follows a strict role split:
  - `*_const.inc` — constants and record offsets only (zero bytes emitted)
  - `*_data.inc` — initialized data only
  - `*_bss.inc` — uninitialized or zero-filled reservations only (`rb` / `dq ?`)
  - `*.inc` — executable code only

# 7.2 Zero-Filled Storage in `.bss`

- Zero-filled buffers and pools belong in `.bss` where supported by the target loader, reducing on-disk image size (e.g., `d_fasm.exe`: ~126 KB → 8 KB; `BOOTX64.EFI`: ~100 KB saved by moving `ProducerFileBuffer` [16 KiB], `BootEnvironmentFileBuffer` [16 KiB], `MemoryMapBuffer` [64 KiB], and `UsbKeyboardDevicePath` [4 KiB] out of `.data`).
- *(CLARITY NEEDED: Verify exact loader/image `.bss` handling and section alignment across every target format.)*

# 7.3 Standard PE32+ / PE64 Entry Template (`shared\pe64_layout.md`)

```fasm
; 1. Constants & record offsets only (zero bytes emitted)
include '../contracts/spatial.inc'
include '../contracts/keys.inc'

; 2. Initialized data (single '.data' section)
section '.data' data readable writeable
    ; Top-level state + *_data.inc includes

; 3. Zero-initialized pools (single '.bss' section -> 0 bytes on disk)
section '.bss' data readable writeable
    ; *_bss.inc includes

; 4. Executable code (single '.text' section)
section '.text' code readable executable
    ; Host + library + application code includes
    ; Entry point

; 5. Target-specific sections
; Windows: section '.idata' import data readable
; UEFI:    section '.reloc' fixups data discardable
```

