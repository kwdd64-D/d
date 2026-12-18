
<summary><h1>AI Architecture Considerations</h1></summary>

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
      <td>d\foundation\d_architecture\governance\ai_architecture_considerations.md</td>
    </tr>
  </tbody>
</table>

<h3> Core Philosophy </h3>

**Don't let edits sprawl across monolithic entry files or drift into ad-hoc constants, duplicate definitions, or mixed substrate calls. Treat the `D:\D\` workspace as a layered, contract-driven system where each layer has strict ownership, clear boundaries, and single-source-of-truth definitions—starting with finishing the machine-negotiation stage before pulling in downstream apps.**

# THE PROMPT

Work on this `D:\D\` task using the layered FASM/UEFI/Windows architecture instead of ad-hoc edits. Follow these rules strictly:

1. **Scope first: machine negotiation before downstream apps.**

   Prioritize completing the machine-negotiation baseline (producer carts, capability discovery/materialization/sealing, pre-exit hardware capture & xHCI handoff/halt, memory-map snapshot, and post-exit bare-metal bring-up/loop) before wiring in downstream apps (`d_fce`, `d_fwb`, `d_tlm`, `d_utils`, `d_fasm`) unless explicitly requested.

2. **Single-owner PE sections & role-typed `.inc` files.**

   Only the top-level entry file (`.asm` / `.fasm`) declares PE/COFF sections (`.text`, `.data`, `.bss`, and `.idata` or `.reloc`) and controls include order. Every `.inc` file must contain zero section directives and match one role:

   - `*_const.inc` (or `contracts/*.inc`) — constants and record offsets only; zero bytes emitted.
   - `*_data.inc` — initialized data only.
   - `*_bss.inc` — uninitialized/zero-filled reservations only (`rb` / `dq ?`).
   - `*.inc` (in `core/` or `drivers/`) — executable code only.

   Zero-filled buffers and pools live exclusively in `.bss`.

3. **Layer 1 — Contracts (`contracts/`).**

   Put all constants, GUIDs, status codes, key/host codes, xHCI constants, and record/field offsets (`AREA`, `DPU1`, `DCT1`, `DCP2`, `DOC1`, `DRP1`, `DRE`, `DMF1`, `DBE1`) in `contracts/`. Never duplicate constants across modules or use raw magic byte offsets/hardcoded RVAs when a symbolic offset or constant belongs in `contracts/`.

4. **Layer 2 — Substrate-Agnostic Core (`core/`).**

   Keep `core/` logic (`bounded_discovery.inc`, `capability_owner.inc`, `raw_input.inc`, `framebuffer.inc`, `draw2d.inc`) completely blind to OS/firmware handles, `EFI_SYSTEM_TABLE`, protocol pointers, and Win32/UEFI API calls. Core routines operate only on raw memory structures, buffers, byte slices, and `AREA` records so they remain reusable across bare-metal UEFI and Windows.

5. **Layer 3 — Hardware & Host Adapters (`drivers/`).**

   Isolate all OS- and hardware-specific calls (Win32 host, UEFI GOP/`SimpleFileSystem`/`SimpleTextInputEx` host, PS/2 8042 & chord projection, pre-exit USB/PCI xHCI capture/ownership/halt, and post-exit direct xHCI DMA rings) in `drivers/`. Implement the four-procedure Host ABI (`HostGetPrimaryBounds`, `HostCreate`, `HostRun`, `HostClose`) and translate platform inputs into canonical `KEY_*` / `HOST_KEY_*` codes.

6. **Layer 4 — Resident Producer Carts & `DOC1` Capsules (`carts/`).**

   Keep loadable producer carts (`BOOTENV.EFI`, `PRODUCER.EFI`) as `format PE64 EFIboot` drivers so they stay resident after `StartImage` returns. Validate `SystemTable` non-null, `EFI_SYSTEM_TABLE_SIGNATURE` (`0x5453595320494249`), and `BootServices` non-null (`[rdx + 96]`), returning `EFI_COMPROMISED_DATA` (`0x8000000000000021`) on failure. Keep `DOC1` capsules and their embedded copy stubs position-independent (RIP-relative addressing, register-only bounds checks, zero relocations or `BootServices` calls) for `EfiLoaderCode` materialization and post-exit survival. Split carts into thin entry files plus `*_code.inc` and `*_data.inc`.

7. **Global naming & bounded context.**

   Prefix global state variables (`g_*`) in `*_data.inc` and `*_bss.inc` so they never collide with FASM `proc` arguments or locals. Keep changes bounded to the specific files needed for the task, and flag any unverified assumptions or `d_uefi_snap` hardware/snapshot checks needed to confirm behavior on real firmware.

   Do not invent unverified register offsets, GUIDs, or hardware behaviors; state clearly when a detail needs confirmation from source files or a `d_uefi_snap` capture.

# Quick checklist to sanity-check AI output against

- [ ] Does the response stay focused on machine negotiation without pulling in unrelated downstream apps prematurely[cite: 1]?
- [ ] Are PE section directives (`section '.text'`, `'.data'`, `'.bss'`, `'.reloc'`/`'.idata'`) confined to the top-level entry file, with zero section directives in `.inc` files[cite: 1, 5]?
- [ ] Are zero-initialized buffers/pools placed in `.bss` rather than `.data`[cite: 1, 5]?
- [ ] Are constants and struct/record offsets placed in `contracts/` instead of duplicated or left as magic numbers[cite: 1]?
- [ ] Does `core/` stay free of UEFI/Win32 API calls and handle dependencies[cite: 1, 5]?
- [ ] Do producer carts use `format PE64 EFIboot`, defensive `SystemTable` validation, and position-independent `DOC1` stubs[cite: 2, 5]?
- [ ] Do global variables in data/BSS files use `g_` prefixes[cite: 1, 5]?
- [ ] Are unconfirmed constants, offsets, or hardware details explicitly flagged rather than guessed[cite: 1, 3]?

# Possible future breakdown

Rather than treating this as one large prompt, we could eventually organize its material by responsibility:
Area	What AI must consider
Scope and sequencing	Whether the requested change belongs in the current development stage
Contracts	Ownership, authoritative definitions, identities and layouts
Core	Substrate independence and permitted dependencies
Drivers and adapters	Hardware, firmware and host-specific responsibilities
Producer carts	Residency, lifecycle, negotiation and ownership
Capsules	Position independence, memory, validation and execution constraints
Memory and sections	Section ownership, data roles and allocation
Naming	Global state and symbol collision avoidance
Evidence	What must be verified rather than assumed
Change scope	Which files and dependent projects are affected

# three complementary levels emerging:

1. General AI governance — how AI is expected to reason, challenge, verify and obtain approval.
2. Architectural constraints — what each layer owns, permits and prohibits.
3. Implementation considerations — what an AI must inspect and account for before generating or modifying code in that layer.

