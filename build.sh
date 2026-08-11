#!/bin/bash
set -e

echo "=== Tidebound Build ==="
echo "Installing dependencies..."
wally install

echo "Building with Rojo..."
mkdir -p build
rojo build default.project.json -o build/tidebound.rbxlx

echo "Build complete: build/tidebound.rbxlx"
echo "Open this file in Roblox Studio to test."
