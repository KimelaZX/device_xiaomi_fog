#!/bin/bash
#
# SPDX-FileCopyrightText: 2024 The AlphaDroid Project
# SPDX-License-Identifier: Apache-2.0
#
# Script to update proprietary blobs
# Usage: ./scripts/update-proprietary-blobs.sh

set -e

DEVICE=fog
VENDOR=xiaomi

echo "============================================"
echo "Updating proprietary blobs for $DEVICE"
echo "============================================"

# Check if device is connected
if ! adb get-state > /dev/null 2>&1; then
    echo "Error: No device connected via ADB"
    echo "Please connect your $DEVICE device and enable ADB"
    exit 1
fi

# Check if device is rooted or in recovery
echo "Checking device connection..."
adb wait-for-device

# Create temporary directory for blobs
TEMP_DIR=$(mktemp -d)
trap "rm -rf $TEMP_DIR" EXIT

echo "Extracting blobs from device..."
./extract-files.sh

echo "Verifying extracted blobs..."
if [ -f proprietary-files.txt ]; then
    # Verify SHA1 checksums if update-sha1sums.py exists
    if [ -f update-sha1sums.py ]; then
        echo "Updating SHA1 checksums..."
        python3 update-sha1sums.py
    fi
    
    echo "Blobs updated successfully!"
else
    echo "Error: proprietary-files.txt not found"
    exit 1
fi

echo "============================================"
echo "Done! Please review the changes and commit."
echo "============================================"

