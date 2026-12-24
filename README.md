# g-AI-org Homebrew Tap

Official Homebrew tap for [g-AI-org](https://github.com/g-AI-org) tools and apps on macOS and Linux.

## Usage

Install any package directly:

```sh
brew install g-ai-org/tools/<package>
```

Or add the tap once and install by name:

```sh
brew tap g-ai-org/tools
brew install <package>
```

## Available Packages

| Package | Type | Description | Repository |
| :--- | :--- | :--- | :--- |
| `trackpad-viz` | Cask | Real-time GPU-accelerated multi-touch trackpad finger visualizer (installs `/Applications/Trackpad Viz.app` + `trackpad-viz` CLI on macOS, `trackpad-viz` binary on Linux) | [g-AI-org/trackpad-viz](https://github.com/g-AI-org/trackpad-viz) |

### Examples

```sh
brew install g-ai-org/tools/trackpad-viz
```

## License

Tap packaging files in this repository are licensed under **AGPL-3.0-only** ([LICENSE](LICENSE)). Individual formulae and casks declare the license of each installed package.
