# 1Password CLI

Use the `op` command-line tool to fetch API tokens and other secrets instead of persisting them in this repo. Store every credential in a 1Password item and refer to it from your shell at runtime.

1. Install the CLI per [1Password's docs](https://developer.1password.com/docs/cli/get-started/), then sign in:

   ```bash
   eval "$(op signin my)"
   ```

2. Fetch specific secrets when you need them:

   ```bash
   export GH_TOKEN="$(op item get 'GitHub Personal Access Token' --field token)"
   export AWS_PROFILE_PASSWORD="$(op item get 'AWS SSO Credentials' --field password)"
   ```

   Replace the item name/field with whatever you chose in 1Password. The values never touch the repo, and you can run the commands manually or wrap them in a script.

3. Keep your shell from logging secrets by storing fetch commands in `~/.zshrc` but never committing secrets themselves:

   ```bash
   if command -v op > /dev/null; then
     export GH_TOKEN="$(op item get 'GitHub Personal Access Token' --field token)"
   fi
   ```

   `op` will prompt you for your master password the first time you use it in a session.

If you add helper scripts or aliases that mention secret names, sanitize them before committing by replacing actual tokens with placeholders or referencing this doc instead.

## GitHub CLI integration

The 1Password CLI includes a `gh` plugin that lets GitHub CLI commands pull credentials directly from your vault. Initialize it once per machine with:

```bash
op plugin init gh
```

When it prompts, choose the GitHub item that stores your personal access token (or any other credential you want `gh` to use). After initialization, you can log into GitHub with:

```bash
op run -- gh auth login --with-token "$(op item get 'GitHub Personal Access Token' --field token)"
```

That command keeps the token in memory only for the duration of the login. You can also embed the `op item get ...` invocation into your scripts or shell hooks instead of storing `GH_TOKEN` in a file.
