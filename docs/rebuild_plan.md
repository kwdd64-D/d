# "D:\d\rebuild_plan.md"

- This is a rebuild plan for the existing work that needs to be aligned with the d architecture

----

1	Publish current D:\D\ architecture and project structure - Shared baseline
2	Add d_uefi_snap and organize its captured data	         - Evidence repository
3	Establish the initial machine-negotiation plan	         - Testable milestones
4	Investigate PS/2 and base video	                         - First working machine interface
5	Refine architecture from actual findings	             - Architecture grounded in reality

----

GitHub should become the shared source of project context, not merely a place to store Markdown

Each project README should eventually tell what the project does, what it owns, what it depends on, 
where its evidence lives, and what its current state is

----

unified structure:

- Architecture establishes what D is intended to be
- Governance establishes how decisions, ownership and changes are handled
- Bedrock investigates what the physical machine actually provides
- UEFI reconnaissance records what the existing machine exposes
- Implementation becomes the process of negotiating those capabilities into something useful

----

next phase deliberately evidence-led:

1. Get the architecture and repository into a stable, accessible state
2. Organize the UEFI reconnaissance evidence
3. Identify the machine's actual capabilities and limitations
4. Choose one small, verifiable point of interaction
5. Use AI to challenge the proposed approach before you spend time implementing it
6. Only then write and test the assembly needed to cross that boundary

----





