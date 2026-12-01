# Repository instructions

## Build, test, and lint

This repository has no unit or integration test suite. Use the `mise` tasks
for configuration checks. Run `mise install` first to install the pinned
check tools.

```bash
mise run check
```

Run the check for the area you changed:

```bash
mise run check:toml
mise run check:shell
mise run check:workflows
mise run secrets
```

For a single file, run its checker directly. For example:

```bash
zsh -n zsh/.zshrc
taplo check --no-schema peek/.config/peek/config.toml
actionlint .github/workflows/gitleaks.yml
```

Install the dotfiles with `mise run stow`. Run `mise run restow` after adding
or moving files inside a package. `mise run setup` installs the pinned tools
and configures this clone to run the pre-commit hook.

## Architecture

This repository is a set of GNU Stow packages, not an application. Each
package mirrors paths under `$HOME`; Stow links those files into place.
`.stowrc` sets the target to `~`, and the `stow`, `restow`, and `unstow`
tasks in `mise.toml` apply the explicit package list in `vars.packages`.

The root `mise.toml` pins repository check tools and defines setup and
validation tasks. The `mise` package contains the global mise configuration
installed at `~/.config/mise/config.toml`; it selects the Node.js LTS line.
The `supacode` package contains Supacode preferences and its custom Ghostty
profile. There is no separate Ghostty package. Repository lists and routes
stay local because they contain machine-specific paths.
The `agents` package installs the repository's reusable assistant
instructions, agents, skills, and templates under `~/.agents/`.

## Repository conventions

- Keep each package's paths relative to `$HOME`. Add new package names to
  `vars.packages` in `mise.toml` and to the Packages table in `README.md`.
- Keep `--no-folding` on Stow tasks. It prevents Stow from linking a whole
  directory and sending application-created files into this repository.
- Add or move package files, then re-stow. Do not edit files in the home
  directory when the tracked package file is the source of the symlink.
- Keep personal secrets and SSH private keys outside the repository. The
  shell may source `~/.config/zsh/secrets.zsh`, which is a local file.
- The pre-commit hook runs `mise run secrets:staged`. The GitHub Actions
  workflow scans Git history with `mise run secrets:history`.
- Keep reusable assistant behavior in the `agents/.agents/` package. Its
  `AGENTS.md` defines global defaults; skill-specific instructions extend
  or override those defaults.
