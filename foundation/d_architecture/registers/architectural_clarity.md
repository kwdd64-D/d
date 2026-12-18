
<summary><h1>Part IV — Architectural Clarity Register & Working Principles</h1></summary>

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
      <td>d\foundation\d_architecture\registers\architectural_clarity.md</td>
    </tr>
  </tbody>
</table>

# 12. Architectural Clarity Register

| Area | Question Requiring Clarity |
|---|---|
| Section ownership | Which section and alignment rules are universal, and which are target-specific? |
| Core | Does `Core` mean shared implementation, foundational software rules, or both? |
| Substrate boundary | What is host-independent versus genuinely hardware-independent? |
| Host ABI | Is the four-procedure contract universal or specifically graphical? |
| Keys | What is the formal distinction between input identities (`KEY_*`) and host actions (`HOST_KEY_*`)? |
| Generated tables | Where is the authoritative format definition independent of generator language? |
| Binary assets | Which validations are required beyond exact byte dimensions? |
| Fact Registry | What categories of facts and derived representations must it track? |
| Global naming | What exactly qualifies as global state requiring a `g_` prefix? |
| Producer lifecycle | What guarantees residency and who owns the loaded image? |
| Capability protocol | What are the exact byte layouts, lifetimes, and relationships between `DPU1`, `DCT1`, `DCP2`, and `DOC1`? |
| Capsules | What is the full execution, memory, alignment, and ownership contract for `DOC1`? |
| Boot phases | What resources and services are valid on each side of `ExitBootServices`, and how are partial failures handled? |
| `Transition` vs `Transaction` | Is a transaction strictly a bounded set of transitions, and how does ownership transfer decompose? |
| `AREA` & `Grid` | Are they shared spatial-domain strategies rather than foundational primitives? |
| Repository | Which boundaries are conceptual and which are only organizational? |

