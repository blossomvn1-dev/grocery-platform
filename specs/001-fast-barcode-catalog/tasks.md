# Implementation Tasks: 001-fast-barcode-catalog

- [ ] **T1:** Implement `Product` entity and `ParsedBarcode` (including `20`–`29` weight-embedded EAN-13 parser) in `GroceryPlatform.Domain` with xUnit tests.
- [ ] **T2:** Implement `GetCatalogSyncQuery` in `GroceryPlatform.Application` and EF Core entity configuration in `GroceryPlatform.Infrastructure`.
- [ ] **T3:** Expose `GET /api/catalog/sync` Minimal API endpoint in `GroceryPlatform.API` and add integration tests.
- [ ] **T4:** Set up Dexie.js IndexedDB schema and background delta-sync service in `frontend/src/shared/db/`.
- [ ] **T5:** Build `useHardwareScanner` hook (POS/PC) and hybrid `CameraBarcodeScanner` (`BarcodeDetector` + `zxing-wasm` worker for Mobile).
- [ ] **T6:** Verify all Acceptance Criteria (`AC-1` through `AC-4`) in `specs/001-fast-barcode-catalog/spec.md`.
