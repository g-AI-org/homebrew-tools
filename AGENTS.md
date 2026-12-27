# Agent instructions

Follow the shared engineering rules in local sibling checkout
`../swe-rules/AGENTS.md`.

This repository (`g-AI-org/homebrew-tools`) is the single official Homebrew tap
for `g-AI-org` tools and apps on macOS and Linux.

## Tap naming and packaging rules

- **Install syntax:** Homebrew resolves `g-ai-org/tools/<package>` to
  `https://github.com/g-AI-org/homebrew-tools.git`. Homebrew allows only 1-part
  (core/tapped) or 3-part (`<owner>/<tap>/<pkg>`) names; 2-part names always
  refer to a tap, and `<owner>` must match the GitHub organization. Keep all
  org formulae and casks in this repository rather than creating per-app taps
  or duplicating `Formula/` files in app repos.
- **Cask vs Formula:** Homebrew forbids Formulae from installing `.app` bundles
  into `/Applications`. Any tool that ships a macOS `.app` bundle (for
  Applications and Spotlight) must live under `Casks/<name>.rb` — use a
  cross-platform Cask with `on_macos` (`app "..."`, `binary "#{appdir}/..."`,
  and symbol `depends_on macos: :ventura` or appropriate release) plus
  `on_linux` (`binary "..."`, `depends_on arch: ...`, `depends_on formula: [...]`).
  Use `Formula/<name>.rb` only for pure CLI tools with no `.app` bundle.
- **Prefer prebuilt release archives:** Pin exact `sha256` checksums from each
  GitHub Release's `SHA256SUMS.txt` so installs finish in under a second with
  zero compiler build dependencies.
- **Ad-hoc signed macOS apps:** Include a `caveats` block explaining the
  one-time Gatekeeper approval (*System Settings → Privacy & Security → Open
  Anyway*) whenever an app bundle is ad-hoc signed instead of Apple-notarized.

## Verification checklist

1. Run `brew audit --cask g-ai-org/tools/<pkg>` (or `--formula` for formulae)
   and confirm zero warnings.
2. Verify Linux block loading (`supports_linux`) for cross-platform casks.
3. Run a clean `brew install g-ai-org/tools/<pkg>` and smoke-test both the
   installed `.app` bundle (when applicable) and the linked CLI binary.
4. Restore `brew developer off` if developer mode was enabled during testing.
