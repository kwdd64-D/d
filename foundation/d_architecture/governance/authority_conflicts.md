
<summary><h1>2. Architecture Authority & Conflict Resolution</h1></summary>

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
      <td>d\foundation\d_architecture\governance\authority_conflicts.md</td>
    </tr>
  </tbody>
</table>

The following order establishes the authority hierarchy for interpreting and modifying projects within `D:\D\`:

1. **Explicit Architectural Constraints** — System-wide architectural rules and formally adopted design constraints.
2. **Shared Contracts** — Authoritative shared interfaces, identities, record layouts, binary formats, and cross-project agreements.
3. **Verified Implementation Facts** — Facts confirmed through source inspection, binary inspection, firmware or hardware capture, runtime diagnostics, or reproducible testing.
4. **Project-Specific Documentation** — Project `README.md` files, implementation notes, task matrices, and local design documentation.
5. **Local Implementation Decisions** — Choices made within an individual implementation that do not redefine higher-level constraints.

# 2.1 Interpretation
- Higher-level authority constrains lower-level implementation.
- Verified implementation facts establish what the implementation actually does, not necessarily what it is supposed to do.
- Project-specific documentation may describe intended or historical behavior. When it conflicts with verified implementation facts, the discrepancy must be identified rather than silently accepting the documentation as current.

# 2.2 Conflict Resolution
When two sources disagree:
- Identify the conflicting information.
- Establish what can be verified from available evidence.
- Determine whether the conflict represents stale documentation, an implementation defect, a contract violation, or an architectural decision requiring review.
- Preserve established architectural constraints unless an explicit architectural revision is authorized.
- Update affected documentation when verified behavior or an approved decision makes it inaccurate.

No lower-level source automatically changes the authority of a higher-level source.

#  2.3 AI Constraint on Evidence vs. Documentation
AI systems must not assume that documentation accurately describes current implementation behavior. They must verify relevant implementation facts before making changes that depend on them. Likewise, AI systems must not treat existing implementation behavior as permission to override established architectural constraints or shared contracts. When evidence and documentation disagree, the discrepancy must be reported and resolved at the appropriate authority level.

