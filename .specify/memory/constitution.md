# Project Constitution — GroceryPlatform

## 1. Tech Stack & Architecture
- **Backend:** .NET 10 (Minimal APIs, EF Core 10, SignalR) following Clean Architecture (`Domain` -> `Application` -> `Infrastructure` -> `API`). `Domain` must have zero external NuGet dependencies.
- **Frontend:** React + TypeScript + Vite PWA with feature-based folders (`pos`, `mobile`, `admin`) and local-first IndexedDB storage (Dexie.js).
- **Database & Hosting:** PostgreSQL (Supabase Free Tier / Arm64 Docker) + .NET 10 & Caddy on Oracle Cloud Always Free (Arm64, 2 OCPU / 12 GB RAM) + Cloudflare Pages.

## 2. Non-Negotiable Performance Budgets
- **Barcode Lookup:** Must resolve locally in IndexedDB in **< 5 ms** (offline-capable via delta sync).
- **Mobile Camera Scan:** Must use native `BarcodeDetector` when supported and `zxing-wasm` (Web Worker) fallback on iOS Safari, targeting **< 30 ms/frame**.
- **POS Hardware Scanner:** Global HID `keydown` interception; cashiers must never need input focus to scan.

## 3. Security & Payment Rules
- **PCI-DSS Scope:** Raw card data must NEVER pass through our frontend or .NET backend. All card payments use external terminal/gateway tokenization + signed webhooks.
- **Idempotency:** All checkout and stock-mutation endpoints must require an `Idempotency-Key` header.
- **AuthZ:** Role-based policies (`Admin`, `Cashier`, `Staff`). Mobile `Staff` tokens cannot access refund, cash-drawer, or admin pricing endpoints.

## 4. Verification Standard
- Every feature must include unit tests for Domain pricing/tax/barcode rules and integration tests for API endpoints before closing `tasks.md`.
