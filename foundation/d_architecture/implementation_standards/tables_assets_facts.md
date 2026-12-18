
<summary><h1>9. Tables, Bulk Assets, Fact Registries & Global Naming</h1></summary>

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
      <td>d\foundation\d_architecture\implementation_standards\tables_assets_facts.md</td>
    </tr>
  </tbody>
</table>

- **Build-Time Static Tables:** Generate lookup tables (rune packs, layouts, GUID tables, PCI tables, opcode maps) externally via `tools\`, sharing record stride and field offsets via `*_format.inc` and computing reservations at assembly time (`rb COUNT * ENTRY_SIZE`). *(CLARITY NEEDED: Authoritative language-neutral schema definition vs. FASM `.inc` representation.)*
- **Externalized Bulk Assets:** Keep model weights (`d_tlm`), shader/kernel bytecode (`d_fce`), and font/glyph/rune packs outside `.exe`/`.efi` binaries. Load at startup into `.bss` or `AllocatePages` arenas and validate exact byte sizes (`count * entry_size`)—plus format/version/record integrity checks as required—before exposing pointers.
- **Fact Registry & Task-to-File Context Matrix:** Every subproject root (`d_frag`, `d_fce`, `d_utils`, `d_uefi_snap`, `bootx64`, `d_fasm`) maintains a Fact Registry and Task-to-File Context Matrix to prevent duplicate definitions (`XHCI_*`, `EFI_*`, raw struct offsets, hardcoded RVAs) and keep human/AI edits bounded to the 2–4 files owning the relevant facts.
- **Global Naming Discipline:** Prefix global state variables with `g_` (`g_hwnd`, `g_host_buffer`, `g_host_w`, `g_host_h`) across `*_data.inc` and `*_bss.inc` files to prevent collisions with FASM `proc` arguments and locals.

