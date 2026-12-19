# "D:\d\docs\rebuild_plan.md"

- This is a rebuild plan for the existing work that needs to be aligned with the d architecture

----

1. Publish and stabilize current D architecture and project structure — Shared baseline (authoritative)
2. Implement minimal Windows host shim + one small observation or consumer path — First exposable for user feedback  
   Acceptance gate: demonstrate headless Machine operation with zero observation cartridges loaded before treating any Windows visual presentation as proof of Machine operation.
3. Collect feedback and correct contracts/ownership only where real use forces a change — Architecture remains authoritative
4. Mark UEFI / bare-metal paths as deferred stubs — Do not implement until Windows feedback justifies opening them
5. Mark FPGA paths as deferred stubs — Lowest priority
6. Refine architecture from actual findings — Architecture grounded in reality

----

GitHub should become the shared source of project context, not merely a place to store Markdown

Each project README should eventually tell what the project does, what it owns, what it depends on, 
where its evidence lives, and what its current state is

----

unified structure:

- Architecture establishes what D is intended to be (Machine domain is invariant)
- Governance establishes how decisions, ownership and changes are handled
- Bedrock investigates what the physical machine actually provides
- Windows host shim provides the first exposable test environment
- UEFI reconnaissance and bare-metal paths are deferred evidence and future work
- Implementation becomes the process of negotiating capabilities under the architecture rules

----

next phase deliberately evidence-led:

1. Get the architecture and repository into a stable, accessible state
2. Expose a minimal Windows host shim for feedback
3. Identify actual capability gaps from that feedback
4. Choose one small, verifiable point of interaction
5. Use AI to challenge the proposed approach before implementing it
6. Only then write and test the assembly needed to cross that boundary
7. Keep all non-Windows paths as deferred stubs until the architecture and feedback loop require them
