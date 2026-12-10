# Leefast Homebrew Tap (`leefast-ai/homebrew-tap`)

Official Homebrew tap for the 13 single-binary [Leefast](https://leefast.com) developer CLIs on macOS (Apple Silicon & Intel) and Linux (ARM64 & x86_64).

## Quick Start

Add the tap once:

```bash
brew tap leefast-ai/tap
```

Install any CLI individually:

```bash
brew install leefast-ai/tap/vela          # Vela Design System CLI & local MCP
brew install leefast-ai/tap/gate          # Leefast Gate AI Agent & MCP gateway
brew install leefast-ai/tap/deck          # Leefast Deck cross-agent control plane
brew install leefast-ai/tap/snap          # Leefast Snap web design style extractor
brew install leefast-ai/tap/reel          # Leefast Reel product demo video director
brew install leefast-ai/tap/leefast-eval  # Leefast Eval prompt, skill & MCP regression runner
brew install leefast-ai/tap/parse         # Leefast Parse layout-aware PDF & OCR CLI
brew install leefast-ai/tap/launch        # Leefast Launch Go + React 19 + SQLite scaffolder
brew install leefast-ai/tap/mox           # Leefast Mox local node runtime & E2EE relay CLI
brew install leefast-ai/tap/leefast-audit # Leefast Audit security, SEO and GEO CLI
brew install leefast-ai/tap/leefast-vox   # Leefast Vox transcription and dubbing CLI
brew install leefast-ai/tap/leefast-crawl # Leefast Crawl web-to-Markdown CLI
brew install leefast-ai/tap/leefast-pixel # Leefast Pixel image CLI
```

Or install all 13 tools in one command:

```bash
brew install leefast-ai/tap/vela \
  leefast-ai/tap/gate \
  leefast-ai/tap/deck \
  leefast-ai/tap/snap \
  leefast-ai/tap/reel \
  leefast-ai/tap/leefast-eval \
  leefast-ai/tap/parse \
  leefast-ai/tap/launch \
  leefast-ai/tap/mox \
  leefast-ai/tap/leefast-audit \
  leefast-ai/tap/leefast-vox \
  leefast-ai/tap/leefast-crawl \
  leefast-ai/tap/leefast-pixel
```

> **Note on `leefast-eval`**: The binary is intentionally named `leefast-eval` to avoid colliding with the POSIX shell built-in `eval`.

## Formula Matrix

| Formula | Binary | Version | Homepage | Live Checksums |
| --- | --- | --- | --- | --- |
| `vela` | `vela` | `1.0.1` | https://vela.leefast.com | https://vela.leefast.com/downloads/checksums.txt |
| `gate` | `gate` | `0.1.0` | https://gate.leefast.com | https://gate.leefast.com/api/v1/cli/downloads/checksums.txt |
| `deck` | `deck` | `0.1.0` | https://deck.leefast.com | https://deck.leefast.com/api/v1/cli/downloads/checksums.txt |
| `snap` | `snap` | `0.1.0` | https://snap.leefast.com | https://snap.leefast.com/api/v1/cli/downloads/checksums.txt |
| `reel` | `reel` | `0.1.0` | https://reel.leefast.com | https://reel.leefast.com/api/v1/cli/downloads/checksums.txt |
| `leefast-eval` | `leefast-eval` | `0.1.0` | https://eval.leefast.com | https://eval.leefast.com/api/v1/cli/downloads/checksums.txt |
| `parse` | `parse` | `0.1.0` | https://parse.leefast.com | https://parse.leefast.com/downloads/checksums.txt |
| `launch` | `launch` | `0.1.0` | https://launch.leefast.com | https://launch.leefast.com/api/v1/cli/downloads/checksums.txt |
| `mox` | `mox` | `0.1.0` | https://mox.leefast.com | https://mox.leefast.com/downloads/v0.1.0/checksums.txt |
| `leefast-audit` | `leefast-audit` | `0.1.0` | https://audit.leefast.com | https://audit.leefast.com/downloads/checksums.txt |
| `leefast-vox` | `leefast-vox` | `0.1.0` | https://vox.leefast.com | https://vox.leefast.com/downloads/checksums.txt |
| `leefast-crawl` | `leefast-crawl` | `0.1.0` | https://crawl.leefast.com | https://crawl.leefast.com/downloads/checksums.txt |
| `leefast-pixel` | `leefast-pixel` | `0.1.0` | https://pixel.leefast.com | https://pixel.leefast.com/downloads/checksums.txt |

## Upgrade & Uninstall

```bash
brew update
brew upgrade leefast-ai/tap/vela leefast-ai/tap/gate leefast-ai/tap/deck leefast-ai/tap/snap leefast-ai/tap/reel leefast-ai/tap/leefast-eval leefast-ai/tap/parse leefast-ai/tap/launch leefast-ai/tap/mox leefast-ai/tap/leefast-audit leefast-ai/tap/leefast-vox leefast-ai/tap/leefast-crawl leefast-ai/tap/leefast-pixel
```

## Publishing This Tap to GitHub

This directory is ready to push directly as the root of `github.com/leefast-ai/homebrew-tap`:

```bash
git init -b main
git add README.md Formula/
git commit -m "chore: initial Leefast Homebrew tap formulas"
git remote add origin https://github.com/leefast-ai/homebrew-tap.git
git push -u origin main
```

## Non-Homebrew / Windows Installs

Every CLI also provides verified shell and PowerShell installers directly from its product domain (e.g. `curl -fsSL https://vela.leefast.com/install.sh | sh`) and publishes Windows `amd64`/`arm64` executables alongside SHA-256 checksums.

## Support & Licensing

- Hub & Docs: https://leefast.com/products
- Billing & Licenses: Managed via Creem.io (Merchant of Record); 14-day refund policy at https://leefast.com/legal/refund
- Security & Support: https://leefast.com/security · support@leefast.com
