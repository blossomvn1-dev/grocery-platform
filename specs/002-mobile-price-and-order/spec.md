---
id: 002-mobile-price-and-order
status: draft
verify: dotnet test backend/GroceryPlatform.slnx && npm --prefix frontend run test
---

# Feature 002: Mobile Price Check & Quick Order Creation

## User Stories
1. **As a store staff member or customer on Mobile**, I can scan a product to view its current price, unit, and available stock count.
2. **As a store staff member on Mobile**, I can add multiple scanned items to a mobile cart and submit the order to the POS queue, receiving a short pickup code and QR code for the cashier.

## Acceptance Criteria
- [ ] **AC-1:** Price check screen displays local IndexedDB price immediately (`< 5 ms`) and refreshes live stock asynchronously.
- [ ] **AC-2:** Submitting a mobile order calls `POST /api/orders` (`Status = PendingPOS`) and broadcasts an `OrderQueued` event via SignalR to active POS terminals.
- [ ] **AC-3:** Mobile confirmation screen renders a scannable QR code and 6-character order code so any POS terminal can pull up the cart in one scan.

## Out of Scope
- Processing card or cash payments on mobile devices (payments occur at POS in `003`).
