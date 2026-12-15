# "D:\d\foundation\d_architecture\governance\ownership.md"

### 4. Ownership Model

#### 4.1 Ownership Categories

| Ownership Category | Responsibility |
|---|---|
| Architectural Foundation | Owns foundational rules and definitions shared across `D` |
| Shared Contract | Owns definitions and interfaces consumed by multiple projects |
| Project | Owns project-specific implementation and behavior |
| Adapter or Driver | Owns translation between an external environment and `D`-defined interfaces |
| Generator or Producer | Owns the process that creates a defined output |
| Generated Artifact | Has a producing owner and a defined authoritative source |
| Consumer | Uses an externally owned definition or artifact without redefining it |

#### 4.2 One Owner per Authoritative Definition
Every authoritative definition (record layouts, capability identifiers, host ABI definitions, hardware interface definitions, shared key identities, binary formats/manifests, generated lookup tables, build/packaging rules) must have one designated owner. Other projects may reference or derive representations from these definitions, but must not create competing authoritative versions. An owner cannot independently change a higher-level architectural constraint merely because it implements it.

#### 4.3 Ownership Records
Each shared or significant project-level element should identify: **Element**, **Owner**, **Location**, **Scope**, **Consumers**, **Dependencies**, **Change Impact**, and **Status** (architectural and evidential).