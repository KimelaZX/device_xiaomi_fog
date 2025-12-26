# Changelog

All notable changes to this device tree will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added
- Android 16 support
- Screen recording fixes for 720x1650 resolution
- C2 codec support with proper InputSurface configuration
- HWC VDS (Hardware Composer Virtual Display Support) enabled
- Performance profiles for 720x1650 in media codecs
- FPS limit increased to 120 for H.264 and HEVC encoders
- OMX and C2 codec performance profiles for screen recording
- SELinux policies for screen recording save permissions (system_app, system_server, platform_app)

### Fixed
- Screen recording black screen / crash issues
- MediaRecorder codec selection (now uses C2 instead of OMX)
- Screen recording save permissions (SELinux policies)
- Duplicate Camera and Kernel sections in device.mk
- Formatting inconsistencies (tabs -> spaces)
- Empty lines cleanup

### Changed
- Reorganized device.mk for better structure
- Consolidated Media codec configurations
- Updated to latest device tree structure standards

### Optimized
- Media codec performance for 720x1650 resolution
- Build configuration for Android 16
- Code organization and formatting

## [Previous Releases]

For older changelogs, please refer to git history.

