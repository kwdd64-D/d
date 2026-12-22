# AGENTS.md

This file is the entry point for AI agents working with the D repository.

## Start Here

Read [AI_START_HERE.md](docs/ai_navigation/AI_START_HERE.md) for initial orientation and instructions.

## Architectural Foundations

The three foundational areas are:

- [Intent](foundation/d_intent/README.md)
- [Bedrock](foundation/d_bedrock/README.md)
- [Architecture](foundation/d_architecture/README.md)

Consult the applicable authoritative documents before making technical claims or proposing architectural changes.

## Authority

Follow [Architecture Authority & Conflict Resolution](foundation/d_architecture/governance/authority_conflicts.md).

When sources conflict, identify and report the conflict. Do not silently resolve it or invent a new authority hierarchy.

## Do Not Invent

If a mechanism, behavior, contract, or implementation detail is undefined, explicitly identify it as undefined. Do not fill gaps with assumptions or conventional engineering practices and present them as established D architecture.

Consult the [Architectural Clarity Register](foundation/d_architecture/registers/architectural_clarity.md) when identifying unresolved architectural questions.

## Project Principles

Before writing or reviewing code, consult [Working Principles](foundation/d_architecture/principles/working_principles.md).

Do not independently restate, modify, or override those principles.

## Read-Only by Default

Do not create, modify, move, rename, or delete repository files unless explicitly authorized.

Inspection, analysis, and proposed changes are permitted without modification.

AI navigation documents provide guidance only. They do not override authoritative architecture documents or change the machine architecture.

