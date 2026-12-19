<summary><h1>11. Shared Primitives & Organizational Layout</h1></summary>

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
      <td>d\foundation\d_architecture\implementation_standards\shared_primitives_layout.md</td>
    </tr>
  </tbody>
</table>

- **`AREA` Record (`contracts/spatial.inc`):** 32-byte spatial-domain record (`x, y, z, w, h, d, color, spare`) enabling shift-based indexing (`index * 32 = shl reg, 5`). Scoped exclusively to spatial/rendering domains used by observation cartridges. Not a universal foundational primitive and must not enter the Machine core.
- **Organizational Directory Map** *(organizational scaffolding; architecture determines ownership, not folder names)*:

```text
D:\D\
├── contracts\                  # Pure constants & record offsets (zero bytes emitted)
│   ├── spatial.inc             # Observation-only AREA record (AREA_X, AREA_Y, AREA_W, AREA_H) — must not be included by core-facing modules.
│   ├── fabric_coords.inc       # Compile-time coordinate translation macros (1a01–8P16 -> decimal 0–4095 per spatial_addressing.md, zero runtime bytes).
│   ├── capability.inc          # DCT1, DCP2, DPU1, DOC1, DRP1, DRE
│   ├── facts.inc               # DMF1, DBE1
│   ├── xhci.inc                # DXH1 and xHCI constants (deferred bare-metal)
│   ├── keys.inc                # Canonical KEY_* and HOST_KEY_* identities (decimal)
│   ├── host_abi.inc            # Host procedure contract (external shim)
│   └── uefi.inc                # EFI constants (deferred)
├── core\                       # Candidate core logic; each responsibility pending Ejection Rule evaluation.
│   ├── bounded_discovery.inc   # FindCapability (DCT1/DCP2) — candidate under Ejection Rule evaluation; retain only if proven a fundamental Machine requirement
│   ├── capability_owner.inc    # MaterializeOwnedCapsule & SealOwnedDescriptor — candidate under Ejection Rule evaluation; retain only if proven a fundamental Machine requirement
│   └── raw_input.inc           # AppendRawEvent / ConsumeNextRawEvent (DRP1/DRE) — candidate under Ejection Rule evaluation; retain only if proven a fundamental Machine requirement
│   # framebuffer.inc and draw2d.inc ejected — observation only
├── drivers\                    # Hardware and OS adapters (code only, external to Machine)
│   ├── ps2_keyboard.inc        # 8042 polling (deferred)
│   ├── usb_fw_capture.inc      # Pre-exit UEFI (deferred)
│   ├── pci_xhci_handoff.inc    # Pre-exit PCI (deferred)
│   ├── xhci_keyboard.inc       # Post-exit xHCI (deferred)
│   ├── uefi_host.inc           # Host contract over GOP (deferred)
│   └── win64_host.inc          # Temporary Windows host shim only
├── carts\                      # Standalone loadable capability carts
│   ├── bootenv\                # (deferred)
│   └── producer\               # (deferred)
├── apps\                       # Top-level entry images (host shims or deferred)
│   ├── bootx64\                # Deferred UEFI
│   ├── d_fasm\                 # Temporary Windows observation host shim
│   ├── d_fce\                  # Deferred
│   ├── d_fwb\                  # Deferred
│   ├── d_tlm\                  # Deferred
│   └── d_utils\                # Deferred
├── d_uefi_snap\                # Diagnostic evidence only
└── tools\                      # Host-side build and validation
```
