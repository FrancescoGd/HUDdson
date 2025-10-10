# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/)
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html)
## [1.0.2] - 2025-10-10

### 🚀 Features

- Changed clear/update logic
- Support for custom HUD colour

### 🐛 Bug Fixes

- A shameful oversight: HudScore needs to be a 16bit value!
- *(release-scripts)* Use --tag to finalize changelog without unreleased section

### ⚙️ Miscellaneous Tasks

- Updated usage manual and example program
## [1.0.1] - 2025-09-04

### 📚 Documentation

- Align documentation with recent changes

### 🎨 Styling

- *(naming)* Switch all identifiers to PascalCase

### ⚙️ Miscellaneous Tasks

- *(release)* V1.0.1
- *(release-scripts)* Update release scripts and cliff.toml
- *(release)* Fix push target to use 'master' branch instead of 'main' to align with an already existing repo
## [1.0.0] - 2025-09-02

### 🐛 Bug Fixes

- Fixed erroneous placement of the PowerShell script in the wrong folder
- *(release)* Use correct src/HUDdson.bas path in release scripts

### 📚 Documentation

- *(readme)* Correct minor typos and formatting

### ⚙️ Miscellaneous Tasks

- *(release)* V1.0.0
- Add minimal cliff.toml with formatted date and clickable links
- *(release-dry)* Add/update micro test script for release process simulation
- Initial commit of genericized code extracted from another project of mine
---

Supported commit types:
- `feat`: New features
- `fix`: Bug fixes
- `docs`: Documentation changes
- `style`: Code style updates (formatting, whitespace, etc.)
- `refactor`: Code refactoring without functional changes
- `test`: Adding or updating tests
- `chore`: Maintenance tasks

Generated automatically with [git-cliff](https://github.com/orhun/git-cliff)
