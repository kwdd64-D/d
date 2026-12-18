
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
      <td>12/14/26</td>
      <td>0.1.0</td>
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

