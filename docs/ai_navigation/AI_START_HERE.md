# AI Start Here

**Last verified:** 2026-12-22

This document is the starting point for AI systems working with the D repository.

Its purpose is to provide a clear route into the repository without requiring every document, experiment, or implementation to be read before beginning a task.

AI navigation is optional support for understanding the repository. It does not create architectural authority, change the Machine, or replace human-facing documentation.

## 1. Begin with the Foundations

Read these three documents first:

1. [D Intent](../../foundation/d_intent/README.md)
2. [D Bedrock](../../foundation/d_bedrock/README.md)
3. [D Architecture](../../foundation/d_architecture/README.md)

These provide the starting context for understanding D.

**Bedrock note:** The Bedrock documents identify Power, Reset, and Clock Source as physical subjects that must be understood. Their detailed findings are still being documented. Do not treat the investigation topics or questions as verified hardware findings.

## 2. Follow the Architecture

The architecture README provides navigation, but the following documents contain important foundational material.

### Conceptual Model

Start with the [Conceptual Model](../../foundation/d_architecture/conceptual_model/README.md), then consult the individual documents relevant to the task:

- [Physical Reality](../../foundation/d_architecture/conceptual_model/physical_reality.md)
- [Hardware Capability](../../foundation/d_architecture/conceptual_model/hardware_capability.md)
- [Software Foundation](../../foundation/d_architecture/conceptual_model/software_foundation.md)
- [Software Computation](../../foundation/d_architecture/conceptual_model/software_computation.md)
- [Domain Foundations](../../foundation/d_architecture/conceptual_model/domain_foundations.md)
- [Human Interfaces](../../foundation/d_architecture/conceptual_model/human_interfaces.md)

Some of these documents contain explicit clarity-needed notes. Preserve those distinctions; do not silently resolve them.

### Working Principles

Consult [Working Architectural Principles](../../foundation/d_architecture/principles/working_principles.md) before writing or reviewing code.

Do not reproduce the principles here. Their authoritative wording belongs in that document.

### Implementation Standards

When a task concerns implementation boundaries, memory, addressing, or host behavior, consult the applicable standards:

- [Host / Substrate Boundary & Host ABI](../../foundation/d_architecture/implementation_standards/host_substrate_abi.md)
- [Single-Owner Sections & Memory Layout](../../foundation/d_architecture/implementation_standards/memory_layout.md)
- [Spatial Addressing](../../foundation/d_architecture/implementation_standards/spatial_addressing.md)

Follow links from the implementation standards README for additional material.

## 3. Authority and Conflicts

Read [Architecture Authority & Conflict Resolution](../../foundation/d_architecture/governance/authority_conflicts.md).

The repository defines this authority hierarchy:

1. Explicit Architectural Constraints
2. Shared Contracts
3. Verified Implementation Facts
4. Project-Specific Documentation
5. Local Implementation Decisions

Apply the hierarchy as documented. Do not invent a different hierarchy based solely on folder names, file locations, or apparent age.

**Current documentation limitation:** The [Constraint Registry](../../foundation/d_architecture/registers/constraint_registry.md) exists but does not yet contain its constraint entries. Relevant principles, standards, and contracts must therefore be inspected directly. Do not assume that the registry provides a complete map.

For governance and ownership questions, consult the relevant documents under [Governance](../../foundation/d_architecture/governance/README.md).

## 4. Find the Area Relevant to the Task

Use the root [README](../../README.md) as the main repository navigation point.

Follow the relevant area's README to find its contents. Do not assume that every directory has the same purpose or authority.

The README is the owner of the repository's top-level area descriptions. Do not duplicate those descriptions here.

## 5. Check for Unresolved Questions

Consult the [Architectural Clarity Register](../../foundation/d_architecture/registers/architectural_clarity.md) when a task touches an area whose definition or boundary may still be unresolved.

When a task depends on an unresolved question:

1. Identify the question.
2. Determine whether available evidence answers it.
3. If it remains unresolved, report the limitation.
4. Do not turn a proposed solution into an established architectural fact.

## 6. Verify Before Relying on an Implementation

When a task concerns existing behavior, inspect the relevant implementation and its dependencies.

Keep three things distinct:

- What the architecture requires.
- What the documentation says.
- What the implementation demonstrably does.

Documentation does not automatically prove implementation behavior. Existing implementation behavior does not automatically establish architectural approval.

Use evidence appropriate to the claim. If the available evidence is insufficient, say so.

For detailed change and verification expectations, consult the applicable project documentation and validation instructions.

## 7. Default Working Behavior

Unless explicitly authorized otherwise:

- Inspect and analyze; do not modify repository files.
- Do not create, modify, move, rename, or delete files.
- Do not silently correct documentation while performing another task.
- Do not consolidate, discard, or replace material because it appears duplicated or obsolete.
- Do not invent missing contracts, interfaces, hardware details, or implementation behavior.
- Present proposed changes separately from verified existing facts.
- Identify the exact files and reasoning behind a proposed change.

When a change is authorized, keep it bounded to the approved task. Report what changed and what was not changed.

