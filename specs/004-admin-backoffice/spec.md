---
id: 004-admin-backoffice
status: draft
verify: dotnet test backend/GroceryPlatform.slnx && npm --prefix frontend run test
---

# Feature 004: PC Admin Back-Office & Reporting

## User Stories
1. **As a store Admin on PC**, I can create, edit, and deactivate products, adjust stock levels with audit reasons, and print thermal barcode labels.
2. **As a store Admin on PC**, I can view daily sales totals split by Card vs. Cash and audit transaction history.

## Acceptance Criteria
- [ ] **AC-1 (RBAC):** All `/api/admin/*` endpoints enforce `[Authorize(Roles = "Admin")]`.
- [ ] **AC-2 (Audit Trail):** Every manual stock adjustment requires a reason code (`Restock`, `Damaged`, `Shrinkage`, `Correction`) and records the acting admin's user ID.
- [ ] **AC-3 (Daily Sales Summary):** Dashboard displays daily revenue, order count, average basket size, and Card/Cash breakdown.

## Out of Scope
- Multi-branch franchise accounting.
