# Changelog

All notable changes to `leidarljos.github.io` are documented in this file.

## Unreleased

### Added

- The accession note says that a citation is not a merge.

## 0.1.3 - 2026-12-25

### Fixed

- The sit page runs as written. Its pack has a home and a port of its own, so `finish` keeps the lesson and `search` finds it.
- The policy page, the home page, the reference and the argv note describe the command check as ljos v1.4.0 behaves: a rule names the risk and the command runs.
- The first write page shows what `remember`, `search` and `due` print.
- `deedar create file` takes `--name` or `--id`.

### Added

- The sit page takes one ticket through memory, agreement and handover, from the install line to the clean-up.
- A handbook note on handing work over.
- CI installs the current release with each page's own commands, runs the rest of them, and compares the output with the page.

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
