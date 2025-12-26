#!/bin/bash
#
# SPDX-FileCopyrightText: 2024 The AlphaDroid Project
# SPDX-License-Identifier: Apache-2.0
#
# Script to clean device tree build artifacts
# Usage: ./scripts/clean-tree.sh [--all]

set -e

DEVICE=fog

echo "============================================"
echo "Cleaning device tree for $DEVICE"
echo "============================================"

# Parse arguments
CLEAN_ALL=false
if [ "$1" = "--all" ]; then
    CLEAN_ALL=true
    echo "Cleaning all build artifacts..."
else
    echo "Cleaning build artifacts..."
fi

# Clean common build artifacts
echo "Removing .repo/local_manifests..."
rm -rf .repo/local_manifests

# Clean vendor tree if exists
if [ -d "../../vendor/xiaomi/fog" ]; then
    echo "Cleaning vendor tree..."
    cd ../../vendor/xiaomi/fog
    rm -f fog-vendor.mk
    cd ../../../../device/xiaomi/fog
fi

# Clean extracted blobs if --all
if [ "$CLEAN_ALL" = true ]; then
    echo "Removing extracted proprietary files..."
    # This would remove vendor files if needed
    echo "WARNING: --all flag should be used carefully"
fi

echo "============================================"
echo "Done! Device tree cleaned."
echo "============================================"

