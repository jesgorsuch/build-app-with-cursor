# Consuming this package in another git repo

Use this toolkit as a **versioned git submodule**. Pin a release tag, then update only when you want newer agents/templates.

Default install path: `vendor/build-app-with-cursor/`

Current version: see [`VERSION`](VERSION) and [`CHANGELOG.md`](CHANGELOG.md). Tags look like `v1.0.0`.

## Add to another repo (pin a version)

From the root of your application repository:

```bash
# Pin to a tagged release (recommended)
git submodule add https://github.com/jesgorsuch/build-app-with-cursor.git vendor/build-app-with-cursor
cd vendor/build-app-with-cursor
git fetch --tags
git checkout v1.0.0
cd ../..
git add vendor/build-app-with-cursor
git commit -m "Add build-app-with-cursor submodule at v1.0.0"

# Wire package paths into the consumer root
./vendor/build-app-with-cursor/scripts/install-into-repo.sh
```

The install script creates symlinks at your repo root for `_agents`, `plans`, `_templates`, and `.cursorrules` (skips `.cursorrules` if you already have one). It also ensures a local `outputs/` directory and adds `outputs/` to `.gitignore`.

Commit the symlinks (and any `.gitignore` change) in the consumer repo if you want teammates to get the same layout:

```bash
git add _agents plans _templates .cursorrules .gitignore
git commit -m "Link build-app-with-cursor package into project root"
```

## Clone a consumer that already uses the submodule

```bash
git clone --recurse-submodules <consumer-repo-url>
```

If you already cloned without submodules:

```bash
git submodule update --init --recursive
./vendor/build-app-with-cursor/scripts/install-into-repo.sh
```

## Update to a newer release (when desired)

Submodule updates are **intentional**. The parent repo records the exact commit; nothing auto-updates.

```bash
cd vendor/build-app-with-cursor
git fetch --tags
git checkout v1.1.0    # pick the tag you want; or: git checkout main && git pull
cd ../..
git add vendor/build-app-with-cursor
git commit -m "Bump build-app-with-cursor to v1.1.0"
./vendor/build-app-with-cursor/scripts/install-into-repo.sh
```

To track the latest commit on `main` instead of a tag:

```bash
cd vendor/build-app-with-cursor
git fetch origin
git checkout main
git pull origin main
cd ../..
git add vendor/build-app-with-cursor
git commit -m "Bump build-app-with-cursor to latest main"
```

## Windows / symlink notes

Symlinks need Developer Mode or elevated privileges on some Windows setups.

Copy fallback (no symlinks):

```bash
FORCE_COPY=1 ./vendor/build-app-with-cursor/scripts/install-into-repo.sh
```

Or create links manually with `mklink` / `mklink /D` from an elevated prompt.

After `FORCE_COPY=1`, re-run the copy (or switch to symlinks) when you bump the submodule so files stay in sync.

## Existing `.cursorrules`

If your consumer repo already has a root `.cursorrules`, the install script **does not overwrite it**. Merge the package rules from:

`vendor/build-app-with-cursor/.cursorrules`

into your root file, or replace yours with a symlink to the package file.

## What stays local to the consumer

| Path | Ownership |
|------|-----------|
| `vendor/build-app-with-cursor/` | Submodule (versioned package) |
| `_agents`, `plans`, `_templates` | Symlinks into the submodule |
| `outputs/` | Local agent outputs (gitignored; never from the package) |
| App / generated `code/` | Your project |

## Releasing a new version (maintainers)

1. Bump [`VERSION`](VERSION) (no `v` prefix).
2. Update [`CHANGELOG.md`](CHANGELOG.md) (`Unreleased` → new section).
3. Commit on `main`.
4. Tag and push:
   ```bash
   git tag -a vX.Y.Z -m "vX.Y.Z"
   git push origin main
   git push origin vX.Y.Z
   ```

Semver: **MAJOR** = breaking agent/path/workflow changes; **MINOR** = new agents/templates; **PATCH** = docs/fixes.
