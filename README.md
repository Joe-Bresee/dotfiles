# Dotfiles

This repository uses Nix-Darwin for macOS system configuration and package
declarations, and GNU Stow for user-level configuration files.

## Applying configuration

Apply the Darwin system configuration with:

```sh
renix
```

Apply the curated set of Stow packages with:

```sh
./bin/stow
```

Preview the Stow changes first with `./bin/stow --simulate --verbose`. The
helper deliberately lists packages instead of globbing every directory, and
ignores auxiliary files that are not home-directory configuration. All
config packages are Stow-managed, including `btop` and `vscode`. If VS Code
replaces its `settings.json` symlink with a regular file (atomic save),
remove the file and re-run `./bin/stow` to restore the link.

Nix-Darwin reads `nix-darwin/aerospace.toml`, the single AeroSpace config
source. The Stow package path `aerospace/.aerospace.toml` links to that file.

## Application configuration

- Neovim's tracked `nvim/.config/nvim/init.lua` is the current configuration.
  Plugins are managed with Neovim's built-in `vim.pack`.
- OpenCode's portable configuration is in `opencode/.config/opencode/`.
  The Gemini key is read from `~/.secrets/gemini-api-key`; the MCP toolkit path
  uses `$HOME` interpolation. Keep service credentials and generated
  `node_modules` out of this repository.
- Emeraldian's config and custom `everforest-dark-soft` theme live in
  `emeraldian/Library/Application Support/emeraldian/` (stowed as
  `~/Library/Application Support/emeraldian/`). The theme extends the built-in
  `everforest-dark` hues with the softer surfaces used by the other TUIs.
  `state.json` and `auth.json` stay untracked next to the symlinks.
- Atuin is local-only (sync off). Shell init lives in `zsh/.zshrc` and
  `bash/.bashrc`; agent command capture is `opencode/.config/opencode/plugins/atuin.ts`
  and `pi/dot-pi/agent/extensions/atuin.ts`, and both agents search history over
  MCP (`atuin mcp`, configured in OpenCode's `opencode.jsonc` and
  `pi/dot-pi/agent/mcp.json`). On a fresh machine, run
  `atuin setup --yes --sync off` once to create the database and import
  existing shell history and agent threads.
- Pi's settings are in `pi/dot-pi/agent/settings.json` (stowed with
  `--dotfiles` as `~/.pi/agent/settings.json`); keep `auth.json`,
  `models-store.json`, and `sessions/` untracked. Pi packages are pinned in
  its `packages` list there; on rebuild, a nix-darwin activation script
  installs any missing ones for the primary user (Pi also reconciles them
  itself on startup).
- Agent skills live in `agents/dot-agents/skills/` (stowed as
  `~/.agents/skills/`), installed from the Brave `config/skills` bookmarks.
  Pi discovers that directory by default; OpenCode is pointed at it via
  `skills.paths` in `opencode/.config/opencode/opencode.jsonc`.
- Nicotine+'s config is `nicotine/config.template` with the Soulseek
  password replaced by `__NICOTINE_PASSWORD__`. Render the live config with
  `NICOTINE_PASSWORD=... ./nicotine/render-config.sh`.
- `raycast/providers.yaml.template` is based on the current local model
  providers. Render it with `envsubst` after setting the endpoint and API-key
  variables in your local environment. Keep the rendered
  `~/.config/raycast/ai/providers.yaml` and Raycast's token-bearing
  `config.json` out of Git.

## Secrets and machine-specific values

Do not commit passwords, API keys, access tokens, private keys, or exported
application state that contains credentials. Store secrets in macOS Keychain,
`pass`, or a local file with restrictive permissions; reference them from
configuration at runtime rather than putting the value in a tracked file.
OpenCode supports `{file:...}` and `{env:...}` references. For applications
that require literal secrets in generated configuration, keep a template in
Git and render the live file locally.

Keep machine-specific paths and endpoints in environment variables or
untracked local overrides. Use placeholders in templates, and ignore local
override files. Review any account names, email addresses, hostnames, or
absolute paths before publishing this repository; those can be personal even
when they are not credentials. The tracked mail configuration uses password
commands rather than a literal password, but still contains account-specific
settings.

This doc was AI generated.