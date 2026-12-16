# Changelog

All notable changes to `leidarljos.github.io` are documented in this file.

## Unreleased

### Fixed

- Updated `.github/workflows/install-emacs.sh` to fetch the GNU ELPA `org-9.8.10.tar.lz` archive with SHA-256 verification and `lzip` extraction after GNU ELPA superseded the uncompressed `.tar` URL.

### Added

- Explicit top-level `permissions: contents: read` on `site.yml`.
- Added `SECURITY.md`, `README.md`, `.editorconfig`, `cog.toml`, and `.github/dependabot.yml`.
