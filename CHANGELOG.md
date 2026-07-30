# Changelog

All notable changes to this project are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## Versioning conventions

| Bump | When |
|------|------|
| **MAJOR** | Breaking agent, path, or workflow changes that require consumer action |
| **MINOR** | New agents, plans, templates, or backward-compatible features |
| **PATCH** | Documentation fixes, clarifications, and non-breaking corrections |

Release tags use a `v` prefix (for example `v1.0.0`). The root `VERSION` file holds the current version without the prefix.

## [Unreleased]

## [1.0.0] - 2026-07-30

### Added

- Initial production-ready 10-agent solution development system
- Agent prompts, plan templates, Composer templates, and `.cursorrules`
- Git submodule consumption docs (`CONSUMING.md`) and install helper (`scripts/install-into-repo.sh`)
- Semver versioning via `VERSION`, this changelog, and `v*` tags

[Unreleased]: https://github.com/jesgorsuch/build-app-with-cursor/compare/v1.0.0...HEAD
[1.0.0]: https://github.com/jesgorsuch/build-app-with-cursor/releases/tag/v1.0.0
