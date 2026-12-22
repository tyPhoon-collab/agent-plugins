# agent-plugins

Agent plugin marketplace repository for Codex, Antigravity (AGY), Pi, and oh-my-pi extensions.

This repository packages lifecycle hooks, reusable skills, rules, and tooling defaults across AI coding agents:
- **`plugins/my-codex`**: Extensions for OpenAI Codex.
- **`plugins/my-agy`**: Extensions for Google Antigravity (AGY).
- **`plugins/my-omp`**: Extensions for oh-my-pi (OMP).
- **`skills/`**: Source of truth for shared agent-agnostic skills. Pi reads this directory directly; the other plugins distribute copies.

## Included capabilities

- **Lifecycle hooks**: Play local sounds for approval requests and completed turns (`afplay` on macOS).
- **squeez integration**: Compress verbose command/tool output via `squeez` (`squeez hook codex-pre-tool-use` in Codex, `extensions/squeez.ts` in Pi, and manual `squeez wrap` guidance in AGY).
- **`my-principles`**: Apply shared personal principles for investigation, implementation, review, documentation, tests, and tools. Invoke it from each harness's instruction file; keep harness-specific customization there.
- **`compact`**: Keep Japanese chat replies concise while preserving technical content and safety-critical detail.
- **`before-after`**: Compare states, methods, options, or results in a table, then add a one-line takeaway.
- **`surface`**: Choose an appropriate Koma surface (Leaf, Neovim, Yazi, or HTML) and render structured visual shares with a unified Gruvbox HTML template.
- **`koma-swarm`**: Orchestrate parallel, cross-harness worker agents on Koma using a shared board, optional worktrees, and `koma status` tracking.
- **`eli5`**: Explain topics from first principles in simple language, using visual structure when it improves understanding.
- **`commit-message`**: Use `type: 日本語の概要` commit messages with Conventional Commits types when a project has no more specific rule.
- **`use-mise`**: Treat `mise.toml` as the source of truth for project tool versions and environment setup while leaving task execution to just.
- **`use-just`**: Treat `justfile` as the project task entrypoint and prefer documented recipes over ad hoc command execution.
- **`use-uv`**: Treat uv as the single tool for Python environments, script execution, and dependency management.
- **`use-vp`**: Treat Vite+ (vp) as the unified toolchain for Web development and package management.
- **`worktree-switch`**: Create and switch Worktrunk worktrees safely.
- **`worktree-finish`**: Merge and remove a completed Worktrunk worktree.
- **`worktree-cleanup`**: Review and remove completed Worktrunk worktrees in batches.
- **`rebase`**: Rebase safely, using `--autostash` when tracked local changes exist.

## Install & Usage

### Sync shared skills

After changing `skills/`, regenerate the copies in all plugins:

```sh
./scripts/sync-skills.sh
```

The command preserves plugin-specific files and agent-specific skills.
Real files are required because Codex does not discover plugin skills through symbolic links.

### Install shared skills with Skills CLI

Install the shared skills to supported agents. The CLI detects installed agents and lets you choose the skills and targets:

```sh
npx skills add tyPhoon-collab/agent-plugins
```

Update installed skills with `npx skills update`.

外部 skill の導入用スクリプト: [`scripts/install-external-skills.sh`](scripts/install-external-skills.sh)

### For Pi

Install the shared skills and Pi extensions:

```sh
pi install git:github.com/tyPhoon-collab/agent-plugins
```

This installs the shared skills and the Pi squeez extension (`extensions/squeez.ts`, requires `squeez` in `PATH` or `~/.claude/squeez/bin/squeez` / `~/.pi/agent/squeez/bin/squeez`). Prefix a command with `--no-squeez ` to bypass wrapping in Codex/Pi hooks. External skills and CLI tools are installed separately.

### For Codex

Install from GitHub:

```sh
codex plugin marketplace add tyPhoon-collab/agent-plugins --ref main
codex plugin add my-codex@agent-plugins
```

After installation, start a new Codex thread. Use `/hooks` to review and trust any lifecycle hooks bundled by installed plugins.

Local development:

```sh
codex plugin marketplace add /path/to/agent-plugins
codex plugin add my-codex@agent-plugins
```

### For Antigravity (AGY)

#### CLI command installation (Recommended)

Install directly from GitHub or a local directory:

```sh
# Remote GitHub repository
agy plugin install https://github.com/tyPhoon-collab/agent-plugins.git

# Local installation
agy plugin install /path/to/agent-plugins/plugins/my-agy

# Validate plugin
agy plugin validate /path/to/agent-plugins/plugins/my-agy
```

#### Manual / Workspace installation

- **Global configuration**:
  ```sh
  mkdir -p ~/.gemini/config/plugins
  ln -s /path/to/agent-plugins/plugins/my-agy ~/.gemini/config/plugins/my-agy
  ```
- **Project workspace**:
  ```sh
  mkdir -p .agents/plugins
  ln -s /path/to/agent-plugins/plugins/my-agy .agents/plugins/my-agy
  ```

### For oh-my-pi (OMP)

Install from the marketplace:

```sh
omp plugin marketplace add tyPhoon-collab/agent-plugins
omp plugin install my-omp@agent-plugins
```

Local development:

```sh
omp plugin marketplace add /path/to/agent-plugins
omp plugin install my-omp@agent-plugins
```
