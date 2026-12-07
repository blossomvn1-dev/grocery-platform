---
id: 001-fast-barcode-catalog
status: ready
verify: dotnet test backend/GroceryPlatform.slnx && npm --prefix frontend run test
---

# Feature 001: Fast Barcode Catalog & Hybrid Scanner

## User Stories
1. **As a store staff member on Mobile**, I can point my phone camera (Android or iOS Safari) at any product barcode and see its price and name within 1 second, even if store Wi-Fi drops.
2. **As a POS cashier on PC/POS**, I can scan items rapidly with a USB/Bluetooth barcode gun without clicking any input box, including weight-embedded deli/produce barcodes (`EAN-13` prefix `20`–`29`).
3. **As an Admin on PC**, I can create/update product prices and barcodes, and all POS/Mobile devices automatically receive the update.

## Acceptance Criteria
- [ ] **AC-1 (Local-First Sync):** `GET /api/catalog/sync?since={utc}` returns active/deleted SKU deltas; frontend stores catalog in IndexedDB and resolves barcode lookups in `< 5 ms`.
- [ ] **AC-2 (Weight-Embedded Barcodes):** Scanning a 13-digit barcode starting with `20`–`29` extracts the 5-digit SKU and 5-digit weight/price and calculates the exact line total.
- [ ] **AC-3 (Cross-Platform Camera):** Mobile scanner decodes `EAN-13`, `EAN-8`, `UPC-A`, `Code-128`, and `QR` on both Chrome Android (`BarcodeDetector`) and iOS Safari (`zxing-wasm` worker), with a 1.2s duplicate-scan cooldown and audio/haptic beep.
- [ ] **AC-4 (Zero-Focus HID):** POS screen captures scanner bursts (`< 35 ms` key interval ending in `Enter`) regardless of active DOM focus.

## Out of Scope
- Creating orders or processing payments (covered in `002` and `003`).
- Thermal barcode label printing (covered in `004`).
