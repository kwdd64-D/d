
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
      <td>12/14/26</td>
      <td>0.1.0</td>
      <td>( )</td>
      <td>d\foundation\d_architecture\implementation_standards\shared_primitives_layout.md</td>
    </tr>
  </tbody>
</table>

- **`AREA` Record (`contracts/spatial.inc`):** 32-byte spatial-domain record (`x, y, z, w, h, d, color, spare`) enabling shift-based indexing (`index * 32 = shl reg, 5`). Keep scoped to spatial/rendering domains rather than treating it as a universal foundational primitive.
- **Organizational Directory Map** *(organizational scaffolding; architecture determines ownership, not folder names)*:

```text
D:\D\
├── contracts\                  # Pure constants & record offsets (zero bytes emitted)
│   ├── spatial.inc             # AREA: 32-byte spatial record
│   ├── capability.inc          # DCT1, DCP2, DPU1, DOC1, DRP1, DRE
│   ├── facts.inc               # DMF1 (48-byte display/fb), DBE1 (32-byte boot env)
│   ├── xhci.inc                # DXH1 and xHCI MMIO/TRB/ring constants
│   ├── keys.inc                # Canonical KEY_* and HOST_KEY_* identities
│   ├── host_abi.inc            # Host procedure contract
│   └── uefi.inc                # EFI status codes, offsets, GUIDs, USB/PCI defs
├── core\                       # Shared substrate-agnostic logic (code only)
│   ├── bounded_discovery.inc   # FindCapability (DCT1/DCP2)
│   ├── capability_owner.inc    # MaterializeOwnedCapsule & SealOwnedDescriptor
│   ├── raw_input.inc           # AppendRawEvent / ConsumeNextRawEvent (DRP1/DRE)
│   ├── framebuffer.inc         # ValidateOwnedFramebuffer & FillOwnedFramebufferColor
│   └── draw2d.inc              # Pixel-buffer drawing primitives (AREA-based)
├── drivers\                    # Hardware and OS adapters (code only)
│   ├── ps2_keyboard.inc        # 8042 polling and Set-1 chord projection
│   ├── usb_fw_capture.inc      # Pre-exit UEFI USB I/O and device-path capture
│   ├── pci_xhci_handoff.inc    # Pre-exit PCI xHCI selection, disconnect, legacy halt
│   ├── xhci_keyboard.inc       # Post-exit direct xHCI DMA rings and polling
│   ├── uefi_host.inc           # Host contract over GOP and DRP1
│   └── win64_host.inc          # Host contract over Win32
├── carts\                      # Standalone loadable capability carts (PE64 EFIboot)
│   ├── bootenv\                # BOOTENV.EFI + *_code.inc / *_data.inc (DBE1)
│   └── producer\               # PRODUCER.EFI + *_code.inc / *_data.inc (DMF1)
├── apps\                       # Top-level entry images (own .text/.data/.bss/.reloc)
│   ├── bootx64\                # Bare-metal UEFI orchestrator (BOOTX64.EFI)
│   ├── d_fasm\                 # Windows rune surface host (d_fasm.exe)
│   ├── d_fce\                  # Firmware Compute Environment
│   ├── d_fwb\                  # Firmware Web Browser
│   ├── d_tlm\                  # Firmware Tiny Language Model
│   └── d_utils\                # Standalone UEFI utilities
├── d_uefi_snap\                # UEFI Shell diagnostic snapshot bundle (startup.nsh)
└── tools\                      # Host-side build, table generation, PE audit & validation
```

