# Contributing to Xiaomi Redmi 10C Device Tree

Thank you for your interest in contributing! This document provides guidelines and information for contributing to this device tree.

## Getting Started

### Prerequisites

- Linux build environment (Ubuntu recommended)
- `repo` tool installed
- Basic understanding of Android build system
- Git knowledge

### Setting Up

1. Install dependencies:
```bash
sudo apt-get install git-core gnupg flex bison gperf build-essential \
  zip curl zlib1g-dev gcc-multilib g++-multilib libc6-dev-i386 \
  libncurses5 lib32ncurses5-dev x11proto-core-dev libx11-dev lib32z-dev \
  ccache libgl1-mesa-dev libxml2-utils xsltproc unzip fontconfig \
  bzip2 python3 python-is-python3
```

2. Configure Git:
```bash
git config --global user.name "Your Name"
git config --global user.email "your.email@example.com"
```

## Contribution Guidelines

### Code Style

1. **Tabs vs Spaces**: Use **4 spaces** for indentation
2. **Line Endings**: Use Unix-style LF line endings
3. **Comments**: Use clear, descriptive comments
4. **Naming**: Follow Android conventions

### Commit Messages

Follow this format:
```
Short summary (50 chars or less)

More detailed explanation if needed. Wrap to about 72 characters or so.
Explain what and why vs. how.

- Bullet points are okay, too
- Use present tense ("Add feature" not "Added feature")
- Reference issues/PRs with "Fixes #123" or "Closes #456"
```

### Pull Request Process

1. Fork the repository
2. Create a feature branch:
   ```bash
   git checkout -b feature/your-feature-name
   ```
3. Make your changes
4. Test thoroughly:
   ```bash
   source build/envsetup.sh
   breakfast fog
   brunch fog
   ```
5. Commit your changes with a descriptive message
6. Push to your fork:
   ```bash
   git push origin feature/your-feature-name
   ```
7. Open a Pull Request on GitHub

### PR Requirements

- [ ] Code follows style guidelines
- [ ] Self-reviewed changes
- [ ] Commits follow commit message guidelines
- [ ] Build tested successfully
- [ ] Device boots and basic functionality works
- [ ] No merge conflicts

## Areas for Contribution

### High Priority

- Bug fixes
- Android 16 compatibility improvements
- Performance optimizations
- Security updates
- Documentation improvements

### Medium Priority

- Feature additions
- UI improvements
- Battery optimizations
- Camera enhancements
- Audio improvements

### Nice to Have

- Additional device variants support
- Build script improvements
- CI/CD setup
- Extended test coverage

## Testing

Before submitting:

1. **Clean build test:**
   ```bash
   make clean
   breakfast fog
   brunch fog
   ```

2. **Basic functionality check:**
   - Boot sequence
   - Screen recording
   - Camera
   - Audio playback
   - Network connectivity
   - Bluetooth

3. **Performance check:**
   - No excessive lag
   - Battery drain is reasonable
   - Memory usage is acceptable

## Reporting Issues

### Before Reporting

1. Check existing issues
2. Search closed issues
3. Test with latest build
4. Gather logs:
   ```bash
   adb logcat > logcat.txt
   ```

### Issue Template

```markdown
**Device:** Redmi 10C (fog)

**Build:** AlphaDroid XX/XX/XXXX

**Issue:** Brief description

**Steps to reproduce:**
1. Step one
2. Step two
3. Step three

**Expected behavior:**
What should happen

**Actual behavior:**
What actually happens

**Logs:**
Paste relevant logcat

**Additional context:**
Any other info
```

## Code Review

All contributions go through code review:

1. Maintainers review PRs
2. Address feedback promptly
3. Discussion is welcome
4. Be respectful and constructive

## Getting Help

- **GitHub Issues:** For bug reports
- **GitHub Discussions:** For questions
- **Telegram:** Check device-specific group
- **GitHub Pull Requests:** For development

## License

By contributing, you agree that your contributions will be licensed under the same license as the project (Apache 2.0).

## Thank You!

Your contributions make this device tree better. We appreciate your time and effort!

