# asdf-cangjie

[Cangjie](https://cangjie-lang.cn) plugin for the [asdf version manager](https://asdf-vm.com).

## Install

```bash
asdf plugin add cangjie https://github.com/dacec354/asdf-cangjie.git
```

## Use

```bash
# List available versions (stable channels plus nightly builds)
asdf list all cangjie

# Show latest stable version
asdf latest cangjie

# Show latest version matching a prefix
asdf latest cangjie 1.3

# Install the latest stable Cangjie SDK version
asdf install cangjie 1.2.1

# Install the newest nightly build (1.3.0-alpha.*)
asdf install cangjie latest:1.3

# Install a specific nightly build
asdf install cangjie 1.3.0-alpha.20261229001009

# Set version (current directory)
asdf set cangjie 1.2.1

# Set version for all directories (home)
asdf set -u cangjie 1.2.1

# Set version using latest
asdf set cangjie latest

# Verify
asdf current cangjie
cjc --version
cjpm --version
```

## Versions and channels

`asdf list all cangjie` includes:

- **LTS** and **STS** releases from `versions.json` (for example `1.0.6`, `1.2.1`).
- **Nightly** builds from `nightly.json` (for example `1.3.0-alpha.20261229001009`),
  which are published daily under the `1.3.0-alpha` line.

`asdf latest cangjie` and `asdf install cangjie latest` resolve to the newest STS
release. Use a prefix such as `latest:1.3`, or a full version string, to install a
nightly build. Nightly entries carry no published checksum, so nightly downloads
are not checksum-verified.

### cjcj toolchain

[cjcj](https://github.com/cjcj-dev/cjcj) is the community Cangjie compiler and
toolchain tracked by the same manifest. It is installed through a `cjcj-` version
prefix, the same way the Python plugin separates `pypy3.10-7.3.15` or
`graalpy-25.0.5.1` from bare CPython versions:

```bash
# List cjcj releases
asdf list all cangjie | tr ' ' '\n' | grep '^cjcj-'

# Install the newest cjcj release
asdf install cangjie latest:cjcj

# Install a specific cjcj release
asdf install cangjie cjcj-0.0.8
```

cjcj releases are resolved from `cjcj.json` (`CANGJIE_CJCJ_MANIFEST_URL`
overrides its location) and their SHA-256 is verified.

> **Note:** Downloads are resolved from the [cangjie-version-manifest](https://github.com/Zxilly/cangjie-version-manifest)
> maintained by the [cjv](https://github.com/Zxilly/cjv) project. Set `CANGJIE_MANIFEST_URL` to
> use a custom mirror, and `CANGJIE_NIGHTLY_MANIFEST_URL` to override the nightly manifest
> (defaults to `nightly.json` next to the configured manifest). `CANGJIE_CJCJ_MANIFEST_URL`
> overrides the cjcj manifest the same way.

## System Requirements

### Linux

- glibc >= 2.27
- libstdc++.so.6 >= 6.0.24 (GLIBCXX_3.4.22)
- libssl.so.3 / libcrypto.so.3 (OpenSSL 3)

```bash
# Ubuntu/Debian
sudo apt-get install build-essential libssl-dev

# Fedora
sudo dnf install gcc-c++ openssl-devel

# Arch
sudo pacman -S gcc openssl
```

### macOS

- macOS 12.0 or later
- libffi

```bash
brew install libffi
```

## Supported Platforms

| Platform | Architectures |
|----------|--------------|
| Linux | x86_64, aarch64 |
| macOS | x86_64 (Intel), arm64 (Apple Silicon) |

## Installed Tools

All Cangjie SDK tools are available as asdf shims:

| Tool | Location | Description |
|------|----------|-------------|
| `cjc` | bin/ | Cangjie compiler |
| `cjc-frontend` | bin/ | Compiler frontend |
| `cjpm` | tools/bin/ | Package manager |
| `cjdb` | tools/bin/ | Debugger |
| `cjfmt` | tools/bin/ | Code formatter |
| `cjlint` | tools/bin/ | Linter |
| `cjcov` | tools/bin/ | Code coverage |
| `cjprof` | tools/bin/ | Profiler |
| `cjtrace-recover` | tools/bin/ | Trace recovery |
| `chir-dis` | tools/bin/ | CHIR disassembler |
| `hle` | tools/bin/ | Heterogeneous language extension |
| `LSPServer` | tools/bin/ | Language server |
| `LSPMacroServer` | tools/bin/ | LSP macro server |

## Credits

Download URLs are resolved from the [cangjie-version-manifest](https://github.com/Zxilly/cangjie-version-manifest)
maintained by the [cjv](https://github.com/Zxilly/cjv) project, a community Cangjie version manager.
Without their work tracking auth-protected download URLs, automatic installation would not be possible.

## License

MIT — see [LICENSE](./LICENSE)
