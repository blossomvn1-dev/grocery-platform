# GroceryPlatform (Spec-Driven Development)

Full-stack grocery store platform supporting:
- **POS & PC Checkout:** Hardware HID barcode scanning, weight-embedded deli/produce barcodes, SignalR mobile order pickup, and idempotent card checkout.
- **Mobile Staff/Customer App:** Sub-2ms local IndexedDB price lookup, hybrid camera scanner (`BarcodeDetector` + `zxing-wasm`), and quick order creation.
- **PC Admin Back-Office:** Product/SKU management, stock ledger, and daily sales reporting.

## Quick Start

1. Run the bootstrap script to scaffold the .NET 10 Clean Architecture solution and React + TypeScript PWA:
   ```bash
   chmod +x scripts/bootstrap.sh
   ./scripts/bootstrap.sh
   ```
2. Review and approve specifications in `specs/` before writing feature code (see `AGENTS.md` and `.specify/memory/constitution.md`).
