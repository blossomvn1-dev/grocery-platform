---
id: 001-fast-barcode-catalog
spec: specs/001-fast-barcode-catalog/spec.md
---

# Technical Plan: Fast Barcode Catalog & Hybrid Scanner

## 1. Domain & Database (.NET 10)
- **Entity `Product`:** `Id (Guid)`, `Sku (string, 5-12 chars)`, `Barcode (string, indexed)`, `Name (string)`, `UnitPrice (decimal)`, `UnitType (Piece | Kilogram)`, `IsActive (bool)`, `UpdatedAtUtc (DateTimeOffset)`.
- **Value Object `ParsedBarcode`:** Parses standard retail barcodes (`EAN-13`, `EAN-8`, `UPC-A`, `Code-128`) and weight-embedded `EAN-13` (`20`–`29` prefix: `PP IIIII WWWWW C`).
- **PostgreSQL Index:** Composite index on `(UpdatedAtUtc)` for delta sync and unique filtered index on `(Barcode) WHERE IsActive = true`.

## 2. API Contract
- `GET /api/catalog/sync?since={iso8601Utc}`
  - Returns `{ serverTimestampUtc, upserted: ProductDto[], deletedIds: Guid[] }`.
  - Cached/compressed with Brotli/Gzip.

## 3. Frontend (React + TypeScript + Dexie.js)
- **IndexedDB (`GroceryCatalogDb`):** `products` table keyed by `id` with unique index on `barcode` and index on `sku`.
- **`useHardwareScanner` Hook:** Window-level `keydown` capture buffer (`< 50 ms` inter-key threshold, `Enter` terminator).
- **`CameraBarcodeScanner` Component:**
  - Feature-detects `window.BarcodeDetector` (filtered to `['ean_13', 'ean_8', 'upc_a', 'upc_e', 'code_128', 'qr_code']`).
  - Falls back to `zxing-wasm` inside a dedicated Web Worker for iOS Safari / Firefox.
  - Crops center 60% x 30% ROI, applies 1,200 ms same-code cooldown, and triggers Web Audio beep + vibration.
