## Device Configuration for Xiaomi Redmi 10/10C/10 Power

The Xiaomi Redmi 10/10C/10 Power (codenamed _"fog/rain/wind"_) is a low range smartphone from Xiaomi.

Redmi 10C was announced and released in March 2022.

## Device Information

| Property | Value |
|----------|-------|
| **Codename** | fog / rain / wind |
| **Model** | Redmi 10C/10/Power |
| **Manufacturer** | Xiaomi |
| **Platform** | Qualcomm Snapdragon 680 (6nm)
| **CPU** |Octa-core (4x2.4 GHz Kryo 265 Gold & 4x1.9 GHz Kryo 265 Silver) |
| **GPU** | Adreno 610 |
| **Shipped Android version**| Android 11 |
| **Current Android Version** | Android 16 |
| **ROM** | AlphaDroid |

## Quick Links

- [Changelog](CHANGELOG.md) - History of changes
- [Contributing](CONTRIBUTING.md) - How to contribute
- [Maintainers](MAINTAINERS) - Device maintainers

## Building

### Prerequisites

- Android 16 tree configured
- Required proprietary blobs
- Proper build environment

### Build Commands

```bash
# Setup build environment
source build/envsetup.sh

# Select device
breakfast fog

# Build ROM
brunch fog
```

### Clean Build

```bash
# Clean tree
./scripts/clean-tree.sh

# Clean and rebuild
make clean
brunch fog
```

### Checking Device Tree

```bash
# Run build checks
./scripts/build-check.sh
```

## Features

### Working
- ✅ Screen recording (720x1650 @ 60fps)
- ✅ Camera
- ✅ Audio playback
- ✅ VoLTE / Wi-Fi Calling
- ✅ Bluetooth
- ✅ NFC 
- ✅ GPS / Navigation
- ✅ Hotspot / Tethering

### Known Issues
- Screen recording requires proper C2 codec configuration
- Some ROM features may vary

## Proprietary Blobs

Blobs are extracted from MIUI Global V14.0.10.0.TGEEUXM (Android 13).

To update blobs:
```bash
./scripts/update-proprietary-blobs.sh
```

## Technical Details

### Media Codecs
- **AVC Encoder:** OMX + C2 support
- **HEVC Encoder:** OMX + C2 support
- **Max Resolution:** 1920x1088
- **Screen Resolution:** 720x1650
- **Max FPS:** 120

### Display
- **Resolution:** 720 x 1650 (HD+)
- **Density:** 280 DPI
- **Refresh Rate:** 60 Hz
- **Aspect Ratio:** 20:9

### Performance
- **CPU:** Cortex-A73 @ up to 2.4 GHz
- **Architecture:** arm64-v8a
- **RAM:** 3 GB / 4GB / 6GB LPDDR4X
- **Storage:** 64GB / 128GB eUFS 2.2

## Credits

- **Maintainer:** Romeo13card
- **ROM:** CrDroid
- **Device Tree Base:** alternoegraha 

## License

```
Copyright (C) 2020-2024 The LineageOS Project

SPDX-License-Identifier: Apache-2.0
```
