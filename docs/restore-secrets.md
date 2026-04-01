# Restore Secrets

Complete these after the bootstrap, not before.

## Identity and Access

- copy `~/.ssh`
- copy `~/.gnupg`
- restore Git signing setup if used
- restore private certificate authorities if used

## Cloud

- run `gh auth login`
- run `gcloud auth login`
- restore `~/.config/gcloud` only if you explicitly want old cached state
- run `aws configure` or your SSO login flow
- restore `~/.aws` only if you intentionally manage named profiles that way

## Containers and Registries

- restore `~/.docker/config.json` if needed
- log in to private registries
- restore any named Docker volumes that contain important local state

## Editors and Workstations

- sign in to VS Code settings sync if you use it
- restore snippets and custom settings if not managed in this repo
- install and sign in to the [1Password CLI](1password-cli.md) so you can fetch secrets on demand without storing them here
- sign in to Chrome if you use browser sync

## Project Secrets

- restore `.env` files from your secure secret source
- restore kube configs
- restore VPN config
- restore any local dev certificates
