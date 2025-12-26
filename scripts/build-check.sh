#!/bin/bash
#
# SPDX-FileCopyrightText: 2024 The AlphaDroid Project
# SPDX-License-Identifier: Apache-2.0
#
# Script to check device tree for Android 16 compatibility
# Usage: ./scripts/build-check.sh

set -e

DEVICE=fog
ANDROID_VERSION=16

echo "============================================"
echo "Checking $DEVICE device tree for Android $ANDROID_VERSION"
echo "============================================"

ERRORS=0
WARNINGS=0

# Check API Level
echo "Checking API Level..."
if grep -q "PRODUCT_SHIPPING_API_LEVEL := 30" device.mk; then
    echo "WARNING: API Level is 30 (Android 13), should be 35+ for Android $ANDROID_VERSION"
    WARNINGS=$((WARNINGS + 1))
fi

# Check HAL versions
echo "Checking HAL versions..."
if grep -q "android.hardware.audio@6.0" device.mk; then
    echo "WARNING: Audio HAL is 6.0, consider upgrading for Android $ANDROID_VERSION"
    WARNINGS=$((WARNINGS + 1))
fi

# Check for C2 InputSurface
echo "Checking Media configuration..."
if ! grep -q "debug.stagefright.c2inputsurface=1" configs/props/system.prop; then
    echo "WARNING: C2 InputSurface not enabled"
    WARNINGS=$((WARNINGS + 1))
fi

# Check for HWC VDS
if ! grep -q "debug.sf.enable_hwc_vds=1" configs/props/system.prop; then
    echo "WARNING: HWC VDS not enabled"
    WARNINGS=$((WARNINGS + 1))
fi

# Check for 720x1650 profiles
echo "Checking media codec profiles..."
if ! grep -q "720x1650" configs/media/media_codecs_performance.xml; then
    echo "ERROR: Missing 720x1650 profile in media_codecs_performance.xml"
    ERRORS=$((ERRORS + 1))
fi

# Check BoardConfig.mk
echo "Checking BoardConfig.mk..."
if ! grep -q "ALLOW_MISSING_DEPENDENCIES := true" BoardConfig.mk; then
    echo "WARNING: ALLOW_MISSING_DEPENDENCIES not set"
    WARNINGS=$((WARNINGS + 1))
fi

# Check kernel config
if ! grep -q "kernel.memtag.enable" BoardConfig.mk configs/*; then
    echo "INFO: kernel.memtag.enable not set (MTE configuration)"
fi

# Check documentation
echo "Checking documentation..."
if [ ! -f "CHANGELOG.md" ]; then
    echo "WARNING: CHANGELOG.md missing"
    WARNINGS=$((WARNINGS + 1))
fi

if [ ! -f "MAINTAINERS" ]; then
    echo "WARNING: MAINTAINERS file missing"
    WARNINGS=$((WARNINGS + 1))
fi

# Summary
echo "============================================"
echo "Check complete:"
echo "  Errors:   $ERRORS"
echo "  Warnings: $WARNINGS"
echo "============================================"

if [ $ERRORS -gt 0 ]; then
    exit 1
elif [ $WARNINGS -gt 0 ]; then
    echo "WARNING: Some issues found, but build may succeed"
    exit 0
else
    echo "SUCCESS: Device tree looks good!"
    exit 0
fi

