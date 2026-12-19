
<summary><h1>13. Working Architectural Principles</h1></summary>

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
      <td>d\foundation\d_architecture\principles\working_principles.md</td>
    </tr>
  </tbody>
</table>

1. **One owner per fact.** Shared definitions must have an identifiable authoritative owner.
2. **Explicit boundaries.** Host, firmware, hardware, shared logic, and application code must not become accidentally interdependent.
3. **Identity before interpretation.** A representation must have a defined identity before software assigns it a role or meaning.
4. **Organization is explicit.** Relationships and arrangements must be defined rather than inferred from incidental file layout or naming.
5. **Physical capability is not computation.** Physical state changes can occur without software-defined computation.
6. **Software computation is defined by software.** Its transitions and transactions are not inherent meanings of electrical transitions.
7. **Shared does not mean universal.** A record or interface should only become universal when its scope and role have been established.
8. **Generated output is not automatically the source of truth.** The authoritative definition and generation process must be identifiable.
9. **Validate before use.** Loaded data, capabilities, and resources must be checked against their declared contracts.
10. **Do not replace working layers prematurely.** Existing assemblers, generators, and host tools remain valid implementation tools while `D`'s own foundations are developed.
11. **Keep the foundation invariant.** Adding domains, applications, or carts should not require redefining the Software Foundation.
12. **Separate current implementation from long-term direction.** A future `D`-native toolchain is not a reason to destabilize working projects before its replacement is ready.
13. **Ejection Rule.** A capability does not belong in the Machine core merely because it is useful, necessary during development, or convenient. Once requirements and interfaces are established, any capability that can operate outside the core without compromising a fundamental Machine requirement (as defined by `d_intent`, `d_bedrock`, and `d_architecture`) MUST be ejected into an external cartridge. The burden of proof is on retaining a responsibility in the core, not on removing it. Existing implementation dependencies, convenience, performance preferences, and historical design decisions do not independently qualify as fundamental requirements.
14. **Human Observation Separation.** Never solve a human observation problem by adding a human observation responsibility to the Machine. If the headless Machine produces a result a human cannot see, that is a reason to build an external observation cartridge, not a reason to modify the Machine core. Runes, text, drawing, and human-readable addresses are external observation skins only.
15. **Project-Wide No-Hex Rule (human maintainability).** All D documentation, contracts, FASM source files, constant tables, and ABI specifications strictly prohibit hexadecimal notation. Use human spatial coordinates (1a01–8P16) for cells in the 4,096-cell fabric, and decimal or FASM-valid binary literals for all other numeric constants, offsets, sizes, masks, and values. Use compile-time coordinate macros to translate human spatial coordinates into linear indices. Audit all AI-generated code and documentation for hexadecimal notation before submission.
16. **Host Shim Boundary.** The Windows path is a temporary external test host shim only. It is not the Machine core and its services are not Machine capabilities. The host-to-Machine contract must contain zero Windows-specific concepts so that Windows and UEFI can each host the Machine without Machine modifications. Machine core logic and cartridges contain zero Win32 API calls, zero text/string engines, and assemble as position-independent flat 64-bit binaries.
17. **Cart Independence and Determinism.** Cartridges must be evaluated for independent operation before any functionality is retained in the core. The Machine core must operate cleanly with zero human observation cartridges loaded and must produce identical results under identical inputs with or without observation cartridges (allowing only for differences in observation resource cost or timing). The core contains no cartridge-specific knowledge, identifiers, or special cases. Removing a cartridge must never require modifying unrelated core functionality.

