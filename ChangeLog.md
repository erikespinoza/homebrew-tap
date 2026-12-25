# ChangeLog

All notable changes to the `erikespinoza/homebrew-tap` repository will be documented in this file.

## [2026.12.25] - Replace `ssh-relay-helper` with `gatekeeper-client`

### Added
- **`Formula/gatekeeper-client.rb`**: Pre-built pure-Go (`CGO_ENABLED=0`) formula for `gatekeeper-client` supporting `darwin/arm64` and `linux/amd64`, tracking `erikespinoza/gatekeeper:main`.
- **`.github/workflows/rebuild-gatekeeper-client.yml`**: Scheduled weekly workflow (Wednesday at 04:23 UTC, `23 4 * * 3`) building `./cmd/gatekeeper-client` with `CGO_ENABLED=0 -trimpath`, publishing releases, and updating `Formula/gatekeeper-client.rb` under the `tap-formula-update` concurrency group.

### Removed
- Removed `Formula/ssh-relay-helper.rb` and `.github/workflows/rebuild-ssh-relay-helper.yml`.

## [2026.12.24] - Add `ssh-relay-helper` Formula & Pure-Go Bazel Rebuild Workflow

### Added
- **`Formula/ssh-relay-helper.rb`**: Pre-built binary formula for `ssh_relay_helper` supporting macOS Apple Silicon (`darwin/arm64`) and Linux (`linux/amd64`), tracking `erikespinoza/ssh-relay:master`.
- **`.github/workflows/rebuild-ssh-relay-helper.yml`**: Scheduled weekly workflow (Wednesday at 04:23 UTC, `23 4 * * 3`) using `bazel-contrib/setup-bazel@0.19.2` to build `//helper/cmd:ssh_relay_helper` with `--@rules_go//go/config:pure=true` (`CGO_ENABLED=0` equivalent), publish releases, and update `Formula/ssh-relay-helper.rb` under the `tap-formula-update` concurrency group.
- **`README.md`**: Documented `ssh-relay-helper` installation, upgrade, and build behavior.

## [2026.12.20] - Sync `huproxyclient` Upstream Documentation

### Changed
- **`README.md`**: Updated `huproxyclient` upstream source link from `erikespinoza/huproxy` to `ThomasHabets/huproxy` to match `Formula/huproxyclient.rb` and `.github/workflows/rebuild-huproxyclient.yml`.

## [2026.12.05] - Switch `huproxyclient` Upstream to `ThomasHabets/huproxy`

### Changed
- **`Formula/huproxyclient.rb`**: Updated `homepage` from `https://github.com/erikespinoza/huproxy` to `https://github.com/ThomasHabets/huproxy` (`cff3428`) and released `2026.12.05` (`eeb0937`).
- **`.github/workflows/rebuild-huproxyclient.yml`**: Updated upstream API URL, checkout repository, and release body to track `ThomasHabets/huproxy:master` (`cff3428`).

## [2026.12.05] - Upgrade GitHub Actions to Node 24 & Enable Go Module Caching

### Changed
- **Node 24 Action Upgrades**: Updated GitHub Actions across `.github/workflows/rebuild-huproxyclient.yml`, `.github/workflows/rebuild-keymaster.yml`, and `.github/workflows/update-wireproxy.yml` to Node 24–native major versions (`actions/checkout@v7`, `actions/setup-go@v7`, `actions/upload-artifact@v7`, `actions/download-artifact@v8`, and `softprops/action-gh-release@v3`).
- **Go Module Caching**: Reordered upstream checkout ahead of `Set up Go` in `rebuild-huproxyclient.yml` and `rebuild-keymaster.yml` and configured `cache-dependency-path` (`huproxy-src/go.sum` and `keymaster-src/go.sum`) so `actions/setup-go@v7` resolves the upstream lockfile cleanly.

## [2026.10.30] - Add AGENTS.md Operational Guidelines

### Added
- **`AGENTS.md`**: Persisted repository agent rules mandating off-peak, staggered cron schedules with arbitrary non-round minute jitter for shared CI/CD runner efficiency, concurrency serialization, and documentation lockstep synchronization.

## [2026.10.30] - Stagger and Jitter Workflow Cron Schedules

### Changed
- **Staggered Cron Timing**: Jittered weekly workflow schedules away from the top-of-the-hour (`:00`) and Sunday midnight congestion to reduce shared runner queue delays and avoid runner stampedes:
  - `rebuild-keymaster.yml`: Tuesday at 04:37 UTC (`37 4 * * 2`)
  - `rebuild-huproxyclient.yml`: Thursday at 05:19 UTC (`19 5 * * 4`)
  - `update-wireproxy.yml`: Saturday at 03:43 UTC (`43 3 * * 6`)

## [2026.10.30] - Add Wireproxy Formula & Upstream Release Updater

### Added
- **`Formula/wireproxy.rb`**: Pre-built binary formula for `wireproxy` supporting macOS Apple Silicon (`darwin/arm64`), macOS Intel (`darwin/amd64`), Linux AMD64 (`linux/amd64`), and Linux ARM64 (`linux/arm64`), consuming official releases from `windtf/wireproxy`.
- **`.github/workflows/update-wireproxy.yml`**: Scheduled weekly workflow (and manual dispatch) to track official GitHub releases from `windtf/wireproxy`, download `checksums.txt`, update `Formula/wireproxy.rb` with verified SHA-256 hashes, and commit with `tap-formula-update` concurrency control.
- **`README.md`**: Updated documentation and installation commands for `wireproxy`.

## [2026.10.30] - Concurrency Control & Bounded Push Retries

### Added
- **Job Concurrency Serialization**: Added `tap-formula-update` concurrency group with `cancel-in-progress: false` across workflows to queue parallel release update jobs cleanly.
- **Bounded Push Retries**: Replaced direct `git push` with a bounded 3-attempt loop performing `git pull --rebase origin main` before pushing to ensure zero race-condition failures.

## [2026.10.30] - Commit SHA Tracking & Build Dependency Fixes

### Added
- **Exact Commit SHA Tracking**: Formulae now track the upstream Git commit SHA via `# commit: <sha>`. Cron workflows query the GitHub API and only trigger rebuilds if the commit SHA has actually changed or if forced.
- **Linux Build Dependencies**: Added `pkg-config`, `libudev-dev`, and `libpcsclite-dev` installation step on Linux runners in `rebuild-keymaster.yml` to resolve Cgo build requirements for smartcard and HID handling.

## [2026.10.30] - Initial Tap Scaffolding

### Added
- **`Formula/keymaster.rb`**: Pre-built binary formula for Keymaster client supporting macOS Apple Silicon (`darwin/arm64`) and Linux (`linux/amd64`), tracking upstream `Cloud-Foundations/keymaster:master`.
- **`Formula/huproxyclient.rb`**: Pre-built binary formula for `huproxyclient` supporting macOS Apple Silicon (`darwin/arm64`) and Linux (`linux/amd64`), tracking `erikespinoza/huproxy:master`.
- **`.github/workflows/rebuild-keymaster.yml`**: Automated GitHub Actions workflow using native runners (`macos-latest` and `ubuntu-latest`) to build, release, and auto-update the Keymaster formula when upstream commits change.
- **`.github/workflows/rebuild-huproxyclient.yml`**: Automated GitHub Actions workflow using native runners (`macos-latest` and `ubuntu-latest`) to build, release, and auto-update the `huproxyclient` formula when upstream commits change.
- **`README.md`**: Tap usage instructions, installation commands, and maintenance runbook.
