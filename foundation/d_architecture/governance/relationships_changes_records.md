# "D:\d\foundation\d_architecture\governance\relationships_changes_records.md"

### 5. Cross-Project Relationships, Change Governance & Records

#### 5.1 Relationship Types
Use consistent relationship types across project documentation: **Depends on**, **Implements**, **Consumes**, **Produces**, **Defines**, **Adapts**, **Validates**, **Extends**, and **Replaces**.

#### 5.2 Shared Contracts as Boundaries
A consumer depends on an explicitly defined interface rather than private producer internals, and is responsible for validating outputs before relying on them. Where applicable, a shared contract specifies:
- Identity and version
- Record layout and field offsets
- Encoding and representation
- Size and alignment
- Valid values and permitted ranges
- Ownership and lifetime
- Input and output expectations
- Error and rejection behavior
- Compatibility requirements

#### 5.3 Change Categories & Required Reasoning
Classify changes before implementation (**Local implementation**, **Project interface**, **Shared contract**, **Dependency**, **Foundational**, **Generated artifact**, **Platform integration**). Significant architectural and cross-project changes must record:
- **Decision:** What is being changed?
- **Reason:** Why is the change necessary?
- **Scope:** Which projects, contracts, and components are affected?
- **Evidence:** What observations, inspections, or tests support the change?
- **Consequences:** What new requirements, dependencies, or compatibility issues result?
- **Status:** Proposed, working, established, unresolved, or verified?

If a requested change conflicts with an established constraint or shared contract, implementation must stop at the conflict and explain the requested behavior, governing constraint/contract, affected projects, available evidence, and required decision.

#### 5.4 Connected Governance Records
1. **Architecture Ownership Registry** — Authoritative owners, definitions, and consumers.
2. **Project Relationship Registry** — Dependencies, producers, consumers, adapters, and implementations across projects.
3. **Constraint Registry** — Established constraints, their scope (`Foundational`, `Structural`, `Contractual`, `Project`, `Platform`, `Build`, `Operational`), and their status.
4. **Architectural Clarity Register** — Proposed and unresolved questions requiring clarification.
5. **Decision Record** — Reasoning behind significant architectural changes.