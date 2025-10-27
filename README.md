# gha-secrets-setup

A tool to simplify GitHub Actions secrets management. `gha-secrets-setup` scans your GitHub Actions workflows, identifies required secrets, and helps you set them up interactively.

## Usage

```text
gha-secrets-setup <repository-url>
gha-secrets-setup -h|--help
gha-secrets-setup -v|--version
```

### Arguments

- `<repository-url>`: GitHub repository URL in the format `owner/repo` or `https://github.com/owner/repo`

### What it does

1. Clones the repository to a temporary directory
2. Scans GitHub Actions workflows for secret references (e.g., `secrets.SECRET_NAME`)
3. Checks which secrets already exist in the repository
4. Prompts you to enter values for missing secrets
5. Creates the missing secrets using the GitHub CLI

### Examples

Set up secrets for a repository:

```shell
gha-secrets-setup owner/repo
# or
gha-secrets-setup https://github.com/owner/repo
```

The tool will:

- List all secrets found in workflows
- Show which secrets already exist
- Prompt for values for missing secrets (input is hidden)
- Create the missing secrets

## Requirements

- [GitHub CLI (`gh`)](https://cli.github.com/) must be installed and authenticated
- `git` must be installed

## Installation

### macOS via Homebrew

```shell
brew install cdzombak/oss/gha-secrets-setup
```

### Debian via apt repository

Install my Debian repository if you haven't already:

```shell
sudo apt-get install ca-certificates curl gnupg
sudo install -m 0755 -d /etc/apt/keyrings
curl -fsSL https://dist.cdzombak.net/deb.key | sudo gpg --dearmor -o /etc/apt/keyrings/dist-cdzombak-net.gpg
sudo chmod 0644 /etc/apt/keyrings/dist-cdzombak-net.gpg
echo -e "deb [signed-by=/etc/apt/keyrings/dist-cdzombak-net.gpg] https://dist.cdzombak.net/deb/oss any oss\n" | sudo tee -a /etc/apt/sources.list.d/dist-cdzombak-net.list > /dev/null
sudo apt-get update
```

Then install `gha-secrets-setup` via `apt-get`:

```shell
sudo apt-get install gha-secrets-setup
```

### Manual installation from build artifacts

Pre-built binaries are downloadable from each [GitHub Release](https://github.com/cdzombak/gha-secrets-setup/releases). Debian packages for each release are available as well.

### Build and install locally

```shell
git clone https://github.com/cdzombak/gha-secrets-setup.git
cd gha-secrets-setup
make build

cp out/gha-secrets-setup-[VERSION]-all /usr/local/bin/gha-secrets-setup
chmod +x /usr/local/bin/gha-secrets-setup
```

## About

- Issues: [github.com/cdzombak/gha-secrets-setup/issues](https://github.com/cdzombak/gha-secrets-setup/issues)
- Author: [Chris Dzombak](https://www.dzombak.com)
  - [GitHub: @cdzombak](https://www.github.com/cdzombak)

## License

MIT; see `LICENSE` in this repository.
