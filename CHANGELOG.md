# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0/)
and [Conventional Commits](https://www.conventionalcommits.org/en/v1.0.0/).

## [Unreleased]

### Added
- Initial stable release of HUDdson library.
- Basic HUD initialization, clearing, and updating procedures.
- Example project demonstrating integration.

### Changed
- N/A

### Fixed
- N/A

---

## Versioning notes

- **feat:** for new features in the library.
- **fix:** for bug fixes.
- **docs:** for documentation changes only.
- **refactor:** for code changes that neither fix a bug nor add a feature.
- **perf:** for performance improvements.
- **test:** for adding or updating tests.
- **chore:** for maintenance tasks (build, tooling, etc.).

When releasing a new version:
1. Update the `CHANGELOG.md` with the new version number and date.
2. Move relevant entries from `[Unreleased]` into the new version section.
3. Tag the commit with the version number (e.g., `v1.0.0`).
4. But there's an `release.sh` script that saves you the hassle of all of the above
