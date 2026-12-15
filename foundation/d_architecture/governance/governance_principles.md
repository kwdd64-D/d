# "D:\d\foundation\d_architecture\governance\governance_principles.md"

### 3. Governance Principles

1. **Ownership must be explicit.** Every architectural fact, contract, shared definition, generated artifact, and implementation responsibility must have an identifiable owner (answering where it is defined, who maintains it, who can change it, who depends on it, and what must be reviewed when it changes). Shared use does not imply shared ownership.
2. **Constraints must be explicit.** A project must not independently redefine a shared contract, change a foundational rule, or introduce a dependency that violates the established architecture.
3. **Organization must be intentional.** File placement alone does not establish architectural ownership. A file in a shared directory is not automatically a universal architectural definition.
4. **Relationships must be visible.** Cross-project dependencies and producer/consumer effects must be documented so change impact can be determined before implementation.
5. **Architecture and implementation are distinct.** An implementation does not become architecturally correct merely because it exists, and documentation does not prove that an implementation behaves as described.