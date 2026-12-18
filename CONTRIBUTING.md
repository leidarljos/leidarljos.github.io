# Contributing to leidarljos.github.io

Thank you for contributing to `leidarljos/leidarljos.github.io`.

## Branching and commits

1. Branch from `develop` using a focused topic branch (`feat/<slug>`, `fix/<slug>`, `docs/<slug>`, `ci/<slug>`, `chore/<slug>`).
2. Use Conventional Commits (`feat:`, `fix:`, `perf:`, `refactor:`, `docs:`, `test:`, `build:`, `ci:`, `chore:`, `style:`).
3. Keep release branches clean: merge `develop` into `main` with `--no-ff` and tag SemVer releases as `vX.Y.Z`.
4. Record user-visible changes under `## Unreleased` in `CHANGELOG.md`. On a release, move those notes under the version heading. Do not pin crate versions on pages that name `releases/latest` or that quote a dated measurement.

## Verification before opening a pull request

The handbook export needs Emacs 29.3 and Org 9.8.10, which
`.github/workflows/install-emacs.sh` installs. From the repository root:

```console
python3 -m unittest discover tests
python3 scripts/check_workflow_pins.py
./org/build.sh
.github/workflows/check-handbook.sh
```

GitHub Actions workflows pin every external action to a 40-character commit SHA and declare explicit top-level `permissions:`.

Never commit secrets, credentials, or floating `:latest` container image tags.

## Security issues

Report security vulnerabilities privately as described in [SECURITY.md](SECURITY.md).
