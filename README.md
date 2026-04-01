# pop-workstation

Reproducible Pop!_OS workstation bootstrap. Runs idempotently — safe to re-run on an existing machine.

**What gets installed:**

| Category | Tools |
|----------|-------|
| Desktop apps | VS Code, Chrome, 1Password, Postman, Steam |
| Shell / editor | zsh, vim, tmux |
| C / C++ | gcc, g++, clang, cmake, gdb, make, build-essential |
| Languages | Go, Rust, Python 3 + Poetry + pipx, Node (nvm), Java (sdkman), Ruby (rbenv) |
| DevOps | Docker, Terraform, Terragrunt, Packer, Ansible, AWS CLI, gcloud |
| CLI utilities | git, gh, jq, fzf, ripgrep, bat, fd, direnv |
| AI | Claude Code |

Secrets, credentials, and browser sessions are never written by this repo.

---

## Prerequisites

- Fresh Pop!_OS install (22.04 or 24.04)
- Internet access
- `sudo` rights for your user (default on Pop!_OS)

Pop!_OS ships with `git` pre-installed, so you can clone this repo immediately after first boot without running anything else first.

---

## Getting the Pop!_OS ISO

Download the matching Pop!_OS 24.04 LTS NVIDIA image into the already-ignored `artifacts/` directory before running the bootstrap scripts. The commands below mirror the download page's API-reported hash and filename:

```bash
mkdir -p artifacts
curl -L --fail --continue-at - \
  --output artifacts/pop-os_24.04_amd64_nvidia_23.iso \
  'https://iso.pop-os.org/24.04/amd64/nvidia/23/pop-os_24.04_amd64_nvidia_23.iso'
sha256sum artifacts/pop-os_24.04_amd64_nvidia_23.iso
# expected: 7b5a30393c2a082458a0afaaf48b066b6090c5ecc034d12af387a898654dc8cd
```

The SHA256 above is sourced from the Pop!_OS release API that powers https://system76.com/pop/download/ for the NVIDIA amd64 build, so matching it confirms integrity.


## Step 1 — Get the repo onto the machine

If the repo is private, you have two options before cloning:

**Option A — restore your SSH key first** (recommended)

Copy `~/.ssh` from a backup (USB drive, encrypted backup, etc.) before cloning:

```bash
cp -r /media/$USER/<backup>/ssh ~/.ssh
chmod 700 ~/.ssh
chmod 600 ~/.ssh/id_*
ssh-add
git clone git@github.com:<you>/pop-workstation.git ~/pop-workstation
```

**Option B — clone over HTTPS with a personal access token**

```bash
git clone https://<your-pat>@github.com/<you>/pop-workstation.git ~/pop-workstation
```

Then:

```bash
cd ~/pop-workstation
```

---

## Step 2 — Bootstrap

Run the scripts in order. Each script is idempotent and safe to re-run.

```bash
./bootstrap/00-base.sh
```
Installs `curl`, `git`, `python3`, and `ansible`. This is the only script that must succeed before the rest can run.

```bash
./bootstrap/10-repos.sh
```
Adds vendor APT repositories: Docker, GitHub CLI, 1Password, VS Code, Chrome, Google Cloud, HashiCorp.

```bash
./bootstrap/20-packages.sh
```
Installs all packages from `manifests/apt.txt`.

```bash
./bootstrap/30-language-toolchains.sh
```
Installs: Go, Rust (rustup), Node (nvm), Python + Poetry + pyenv, Java (sdkman), Ruby (rbenv).

```bash
./bootstrap/35-snaps.sh
```
Installs snaps from `manifests/snaps.txt`: Firefox, Slack, Thunderbird, sqlc.

```bash
./bootstrap/40-gui-apps.sh
```
Installs: 1Password, VS Code, Chrome, Steam, Postman (Flatpak).

```bash
./bootstrap/50-cloud-devops.sh
```
Installs: Docker, Terraform, Terragrunt, Packer, Ansible, AWS CLI, gcloud, Session Manager Plugin, Stripe CLI.

```bash
./bootstrap/55-ai-clis.sh
```
Installs: Claude Code (via npm).

```bash
./bootstrap/60-postinstall-checks.sh
```
Installs VS Code extensions and runs the validation script.

---

## Step 3 — Apply configuration with Ansible

After bootstrap, run Ansible to apply dotfiles and set your default shell:

```bash
ansible-playbook -i ansible/inventory ansible/site.yml
```

This copies `.zshrc`, `.vimrc`, `.gitconfig`, and VS Code settings from `dotfiles/` into your home directory.

**Before running**, update the placeholders in `ansible/group_vars/all.yml`:

```yaml
git_user_name: "Your Name"
git_user_email: "you@example.com"
```

---

## Step 4 — Restore secrets and credentials

See [docs/restore-secrets.md](docs/restore-secrets.md) for the full list. At minimum:

```bash
# GitHub
gh auth login

# Google Cloud
gcloud auth login

# AWS (or your SSO flow)
aws configure

# 1Password — sign in via the desktop app GUI
# Docker group — requires logout/login to take effect
```

If you use SSH keys for git operations, restore `~/.ssh` now if you used option B in Step 1.

---

## Step 5 — Validate

```bash
./scripts/validate.sh
```

Expected output is `[ok]` for every tool. See [docs/validation-checklist.md](docs/validation-checklist.md) for interactive checks (display, audio, GPU, Docker build, etc.).

---

## Environment variable overrides

Scripts accept overrides for version pinning:

| Variable | Default | Script |
|----------|---------|--------|
| `NVM_VERSION` | `v0.39.7` | `30-language-toolchains.sh` |
| `NODE_LTS_ALIAS` | `--lts` | `30-language-toolchains.sh` |
| `GO_INSTALL_MODE` | `apt` | `30-language-toolchains.sh` |
| `GO_VERSION` | `1.24.2` | `30-language-toolchains.sh` (tarball mode only) |
| `TERRAGRUNT_VERSION` | `v0.67.16` | `50-cloud-devops.sh` |
| `AWSCLI_VERSION` | `2` | `50-cloud-devops.sh` |

Example — install a specific Go version from the official tarball instead of apt:

```bash
GO_INSTALL_MODE=tarball GO_VERSION=1.24.2 ./bootstrap/30-language-toolchains.sh
```

---

## Repo layout

```
bootstrap/          numbered scripts, run in order
ansible/            dotfile configuration, run after bootstrap
  inventory
  site.yml
  group_vars/all.yml
manifests/          source-of-truth package lists
  apt.txt
  flatpak.txt
  snaps.txt
  vscode-extensions.txt
scripts/
  validate.sh
  install_vscode_extensions.sh
  install_vim_plugins.sh
dotfiles/           zshrc, vimrc, gitconfig, VS Code settings
docs/
  restore-secrets.md
  validation-checklist.md
```

---

## Re-running on an existing machine

All scripts guard installs with `command -v` or directory checks, so re-running is safe. To update a single tool, run only its script.

To re-apply dotfiles without re-running the full bootstrap:

```bash
ansible-playbook -i ansible/inventory ansible/site.yml
```
