# Changelog

All notable changes to `leidarljos.github.io` are documented in this file.

## 0.1.2 - 2026-12-18

### Fixed

- Sitting sections follow ljos v1.4.0: blockers, reclaim, claim, doctor, cards, due, island, playbook, recall, timeline. Open blockers are labelled `blocked-by:`. `children-open` is a `finish --close` refusal.
- Handbook directory canonicals use the absolute site origin.
- Links that open `leidarljos.github.io/vissue` name vissue.
- JSON-LD types the seat as `SoftwareApplication` and `SoftwareSourceCode`, so `codeRepository` is in range, and records ljos v1.4.0.

### Added

- Current crate tags on the crates page and in `llms.txt`.

### Changed

- Current tags refreshed to the 2026-12-18 SOTA wave: ljos v1.4.0, vissue v0.28.4, packset v0.20.0, claimdag v0.12.0, consensus v0.12.0, deedar v0.9.0, kitline v0.6.0, ljos-policyd v0.10.0, phronesis v0.3.3, wavesched v0.2.0.

## 0.1.1 - 2026-12-18

### Fixed

- The home page sitting order matches the specimen: doctor, cards, due, island, blockers, playbook, recall, timeline, reclaim, then the claim.

### Added

- `CONTRIBUTING.md` and `CITATION.cff`.
- `phronesis` in `llms.txt`.

### Changed

- `llms.txt` describes `ljos-policyd` as argv law that prints a verdict. It is not a daemon.

## 0.1.0 - 2026-12-17

### Fixed

- Updated `.github/workflows/install-emacs.sh` to fetch the GNU ELPA `org-9.8.10.tar.lz` archive with SHA-256 verification and `lzip` extraction after GNU ELPA superseded the uncompressed `.tar` URL.

### Added

- Explicit top-level `permissions: contents: read` on `site.yml`.
- Added `SECURITY.md`, `README.md`, `.editorconfig`, `cog.toml`, and `.github/dependabot.yml`.
