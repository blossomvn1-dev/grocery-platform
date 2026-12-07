# GroceryPlatform — Agent Operating Rules

1. **Spec-First Gate:** Never write or modify application code unless an approved `spec.md` (`status: ready` or `in-progress`), `plan.md`, and `tasks.md` exist in `specs/<NNN-feature>/`.
2. **Constitution Compliance:** Every plan and implementation must obey `.specify/memory/constitution.md`.
3. **Traceability:** Work through `tasks.md` sequentially, checking off `[x]` each completed task and verifying every acceptance criterion in `spec.md` before marking a feature `completed`.
4. **Scope Discipline:** Do not add unrequested features or dependencies outside `plan.md`. If requirements are ambiguous, update `spec.md` and ask for confirmation first.
