# AGENTS.md — opencharly/pkg-arch

Arch Linux packaging for the `charly` CLI. The repo owns the `opencharly-git`
`PKGBUILD` (the package is LOCAL-ONLY — not published to the AUR). The package
builds the one `charly` binary, which carries its built-in plugins, from
charly's newest source and installs it system-wide.

Canonical files:

- `PKGBUILD` — the `opencharly-git` package recipe. The version comes from
  `scripts/calver.sh` of opencharly/charly; `depends`/`optdepends` carry every
  runtime OS dependency.
- `opencharly-git.install` — the pacman install hooks.
- `test-build.sh` — builds the package and checks what is in it.
- `test-depends.sh` — the containerd engine stack is in `depends`.
- `README.md` — user overview only; never agent guidance.

## Load these skills first (R0)

- `/charly-internals:repo-setup` — the org landing automation (required workflow,
  native auto-merge, tag-on-merge CalVer) and the new-repo checklist.
- `/charly-tools:charly` — the `charly` toolchain candy and the runtime OS
  dependencies the packages must carry.

## Build / validate / test

- `makepkg -si` — build and install the package locally.
- `bash test-build.sh` — builds the package without installing it, and checks that
  the package and its `charly` have the same version.
- `bash test-depends.sh` — asserts the containerd engine stack (`nerdctl`,
  `cni-plugins`, `rootlesskit`, `buildkit`) is in `depends`.
- The merge gate is the **org-wide** `charly/pr-validator` (required check
  `validate / validate`, defined in `opencharly/.github`); this repo carries no
  per-repo candy gate.

## Modify this repo

- Every runtime OS dependency `charly` invokes belongs in the `depends` array
  (or `optdepends` for the engine/AUR/GPU situational tools). A dependency added
  only to the charly candy's `packaging:` section, or only installed by hand, is
  not sufficient — the package must install cleanly on a fresh host.
- The package version is `charly version`: both come from `scripts/calver.sh` of
  opencharly/charly, and this repository keeps no copy.

## Landing

- PR-only. Every change lands through a pull request; the org-required
  `charly/pr-validator` validates the diff and body and arms native auto-merge on
  PASS. Direct pushes to `main` are blocked.
- History is `git log`: one squash commit per PR, whose message is the PR title and
  body, at its CalVer tag.
- The authoritative rulebook is the umbrella `AGENTS.md` in
  `opencharly/opencharly` and `charly/AGENTS.md` in the charly repo. Do not
  restate its rules here.
