#!/usr/bin/env bash
set -euo pipefail

echo "=== Scaffolding .NET 10 Clean Architecture Solution ==="
mkdir -p backend/src backend/tests
cd backend

if [ ! -f "GroceryPlatform.slnx" ]; then
  dotnet new sln -n GroceryPlatform --format slnx
  dotnet new classlib -n GroceryPlatform.Domain -o src/GroceryPlatform.Domain
  dotnet new classlib -n GroceryPlatform.Application -o src/GroceryPlatform.Application
  dotnet new classlib -n GroceryPlatform.Infrastructure -o src/GroceryPlatform.Infrastructure
  dotnet new webapi -n GroceryPlatform.API -o src/GroceryPlatform.API --use-minimal-apis
  dotnet new xunit -n GroceryPlatform.Domain.Tests -o tests/GroceryPlatform.Domain.Tests
  dotnet new xunit -n GroceryPlatform.API.Tests -o tests/GroceryPlatform.API.Tests

  dotnet sln add src/**/*.csproj tests/**/*.csproj
  dotnet add src/GroceryPlatform.Application reference src/GroceryPlatform.Domain
  dotnet add src/GroceryPlatform.Infrastructure reference src/GroceryPlatform.Application
  dotnet add src/GroceryPlatform.API reference src/GroceryPlatform.Infrastructure
  dotnet add tests/GroceryPlatform.Domain.Tests reference src/GroceryPlatform.Domain
  dotnet add tests/GroceryPlatform.API.Tests reference src/GroceryPlatform.API
fi

cd ..

echo "=== Scaffolding React + TypeScript PWA ==="
if [ ! -d "frontend" ]; then
  npm create vite@latest frontend -- --template react-ts
  cd frontend
  npm install dexie zustand @tanstack/react-query @microsoft/signalr zxing-wasm
  npm install -D vite-plugin-pwa tailwindcss @tailwindcss/vite
  mkdir -p src/app/layouts src/features/pos src/features/mobile src/features/admin src/shared/db src/shared/hooks
  cd ..
fi

echo "=== Done! Next: review specs/001-fast-barcode-catalog/spec.md and start T1 ==="
