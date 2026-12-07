---
id: 003-pos-card-checkout
status: draft
verify: dotnet test backend/GroceryPlatform.slnx && npm --prefix frontend run test
---

# Feature 003: POS Cart, Queue Pickup & Idempotent Card Checkout

## User Stories
1. **As a POS cashier**, I can scan items directly or scan/select a queued Mobile order to load it into the active register cart.
2. **As a POS cashier**, I can complete checkout via external Card Terminal/Gateway or Cash, with automatic receipt generation and inventory deduction.

## Acceptance Criteria
- [ ] **AC-1 (SignalR Pickup):** Mobile orders appear in the POS `ParkedOrdersDrawer` within 1 second without manual page refresh.
- [ ] **AC-2 (Idempotent Card Payment):** `POST /api/checkout/card` requires an `Idempotency-Key` header, initiates payment via `IPaymentTerminal`, and confirms settlement via signed webhook without touching raw card numbers.
- [ ] **AC-3 (Atomic Stock Deduction):** Completing payment transitions the order to `Paid` and writes immutable `StockLedger` entries in a single database transaction.

## Out of Scope
- Admin bulk inventory adjustments and financial reporting (covered in `004`).
