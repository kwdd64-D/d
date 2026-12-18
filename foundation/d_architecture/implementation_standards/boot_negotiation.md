
<summary><h1>10. Producer Carts, Capsules & Staged Boot Negotiation</h1></summary>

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
      <td>d\foundation\d_architecture\implementation_standards\boot_negotiation.md</td>
    </tr>
  </tbody>
</table>

*(Current working UEFI boot negotiation architecture across `six.md`, `bootx64.asm`, and `d_uefi_snap`; stabilize before integrating downstream apps.)*

- **Resident Driver Lifecycle (`format PE64 EFIboot`):** Loadable producer carts (`BOOTENV.EFI`, `PRODUCER.EFI`) use `format PE64 EFIboot` rather than `PE64 EFI` so `StartImage` retains them in memory during pre-exit handoff. *(CLARITY NEEDED: Verify image memory ownership and lifetime guarantees across target UEFI implementations.)*

- **Defensive Entry & Two-Phase `DPU1` Handshake:**
  - Validate `SystemTable != 0` (`rdx`), `EFI_SYSTEM_TABLE_SIGNATURE` (`0x5453595320494249`), and `BootServices != 0` (`[rdx + 96]`), returning `EFI_COMPROMISED_DATA` (`0x8000000000000021`) on failure.
  - Snapshot firmware/GOP facts into typed records (`DBE1` 32-byte boot environment, `DMF1` 48-byte display/framebuffer facts), populate the `DOC1` capsule, and register a private protocol (`InstallProtocolInterface`) exposing a `DPU1` descriptor.
  - Consumers query `DPU1` for `(CapabilityTable*, TableBytes)` (`DCT1` / `DCP2`), read pre-exit facts or materialize `DOC1` capsules into `EfiLoaderCode` pages, and seal ownership prior to `ExitBootServices`.

- **Position-Independent `DOC1` Capsules:** Embed the executable copy stub inside `.data` immediately following the 16-byte `DOC1` header, using strictly RIP-relative addressing (`lea rsi, [CapsulePayload]`), register-only bounds checks (`rcx` destination, `rdx` size, returning `EFI_BUFFER_TOO_SMALL` if undersized), zero relocations, and zero firmware calls so capsules survive `ExitBootServices`.

- **Cart Code/Data Split:** Organize each cart as a thin entry file (`carts/<name>.asm`) owning sections and including `carts/<name>_code.inc` and `carts/<name>_data.inc`.

- **Three-Phase Boot Negotiation Boundary (`bootx64.asm`):**
  1. *Phase A (Pre-Exit Cart & Capability Handoff):* Load producer carts, run `DPU1` → `FindCapability` (`DCT1`/`DCP2`), materialize `DOC1` capsules into `EfiLoaderCode`, seal `OwnedCapabilityTable`, and validate `DMF1` framebuffer geometry.
  2. *Phase B (Pre-Exit Hardware Handoff & Exit):* Capture USB HID boot report + device path, isolate/halt the parent PCI xHCI controller (`TakeXhciOwnershipAndHalt`, `PrepareXhciDma`), snapshot the UEFI memory map, and execute `ExitBootServices`.
  3. *Phase C (Post-Exit Bare-Metal Runtime):* Invoke owned `DOC1` capsules (`DMF1`, `DBE1`), revalidate halted xHCI MMIO, run `DRP1`/`DRE` bounded ring-buffer input (PS/2 + chord projection + direct xHCI DMA rings), and drive bare-metal output.

- **Pre-Negotiation Reconnaissance (`d_uefi_snap`):** Run `startup.nsh` across `FS0:`–`FSF:` into non-overwriting `SnapShot\SNAP_1`–`SNAP_9` directories (`02_HARDWARE`, `04_MEMORY`, `10_ACPI/WPBT`, `11_SECURITY`, `12_ESP`) to inspect PCI topology, memory maps, ACPI tables, and Secure Boot state as observational evidence before tuning negotiation code.

