# Claude Code

Global configuration for [Claude Code](https://claude.ai/code).

## What this topic does

- Installs Claude Code via the native installer (`install.sh`)
- Symlinks every file in `config/` → `~/.claude/` (currently `settings.json`,
  `CLAUDE.md` and `statusline-account.sh`)
- Links each [skill](#skills) in `config/skills/` into both profiles
- Sets up separate [profiles](#profiles) for the Permanent and Philanthropy
  Data Commons workspaces

The symlinks are created at provision time by `install.sh`, which `bootstrap.sh`
runs automatically. It follows the same nested-config pattern as
`postgresql`/`newsyslog`: an existing symlink is left alone, and a real file at
the target is backed up to `<name>.backup` before linking. Drop a new file in
`config/` and it gets linked on the next run — no script changes needed.

Settings reload automatically on save, except `model` and `outputStyle`, which
take effect in a new session.

## settings.json

`config/settings.json` is the source of truth. The live `~/.claude/settings.json`
is a symlink to it, so edits here apply everywhere.

Current keys:

| Key                        | Purpose                                               |
| -------------------------- | ----------------------------------------------------- |
| `alwaysThinkingEnabled`    | Extended thinking on by default                       |
| `effortLevel`              | Persisted reasoning effort (`high`)                   |
| `skipAutoPermissionPrompt` | Don't prompt for the auto-permission opt-in           |
| `permissions`              | `defaultMode: auto`, plus an explicit allow/deny list |
| `attribution`              | Strips the `Co-Authored-By` trailer from commits      |
| `spinnerVerbs`             | Custom "thinking" phrases (see below)                 |
| `theme`                    | Follow the system light/dark appearance               |
| `statusLine`               | Shows the signed-in account and organization          |

## Commit attribution

```json
"attribution": {
  "commit": ""
}
```

An empty `commit` string hides the standard attribution (including the
`Co-Authored-By: Claude` trailer) from git commits. Add `"pr": ""` to also drop
the attribution footer from generated pull request descriptions. (This replaces
the deprecated `includeCoAuthoredBy` boolean.)

## Custom thinking phrases (spinnerVerbs)

The words shown while Claude works are themed for fun. Schema:

```json
"spinnerVerbs": {
  "mode": "replace",
  "verbs": ["Seeking the Ocarina of Time", "..."]
}
```

- `mode: "replace"` — show **only** these phrases.
- `mode: "append"` — add these on top of Claude's built-in defaults.

To add or change phrases, just edit the `verbs` array in
`config/settings.json`. The current set mixes Legend of Zelda, Lord of the
Rings, and Star Wars references.

## Global instructions (CLAUDE.md)

`config/CLAUDE.md` is symlinked to `~/.claude/CLAUDE.md` and holds personal
preferences that apply to **every** project (working style, git habits, editing
defaults). Project-level `CLAUDE.md` files take precedence where they conflict.
Edit it directly — keep it cross-project; project-specific rules belong in that
project's own `CLAUDE.md`.

## Skills

Each directory in `config/skills/` is a skill: a `SKILL.md` with instructions
that load only when a task calls for them. Use one for an occasional multi-step
workflow, and `CLAUDE.md` for what every session needs.

`install.sh` links each skill separately into `~/.claude/skills/` and each
profile's `skills/`, leaving everything already there alone. If a
skill's name is already taken by something other than a symlink, `install.sh`
warns and skips it. To add a skill, create `config/skills/<name>/SKILL.md` and
run `install.sh` again.

| Skill              | Purpose                                             |
| ------------------ | --------------------------------------------------- |
| `adopt-lint-rules` | Adopt new lint rules so that every commit passes CI |

## Profiles

Some workspaces run Claude Code against their own configuration directory,
`~/.claude-<profile>`, so they sign in to a different account while everything
else keeps the personal one.

| Profile     | Workspace (override)                                                        |
| ----------- | --------------------------------------------------------------------------- |
| `permanent` | `~/Code/permanent` (`CLAUDE_PERMANENT_ROOT`)                                |
| `pdc`       | `~/Code/open-tech-strategies/philanthropy-data-commons` (`CLAUDE_PDC_ROOT`) |

- `profiles.zsh` wraps `claude`: inside a workspace it sets
  `CLAUDE_CONFIG_DIR` and layers `<profile>/settings.json` over the base
  settings with `--settings`. `command claude` skips the wrapper.
- For `permanent`, the wrapper also loads the Tank plugins listed in
  `CLAUDE_PERMANENT_PLUGINS` straight from the local checkout with
  `--plugin-dir`, so plugin edits apply on the next session without a
  reinstall.
- `install.sh` links `~/.claude-<profile>/settings.json` to the base
  `config/settings.json`, so each profile inherits every base setting, and
  `~/.claude-<profile>/CLAUDE.md` to `<profile>/CLAUDE.md`, which imports the
  base `CLAUDE.md` before adding workspace-only instructions.
- `~/.claude-<profile>/projects` links to `~/.claude/projects`, so session
  history and auto-memory carry over.
- Put workspace-only settings in `<profile>/settings.json`; lists such as
  `permissions.allow` merge with the base rather than replace it.
- Run `/login` once in each workspace to sign in to its account; its
  credentials are stored separately from the personal account.

To add a profile, create `<profile>/settings.json` and `<profile>/CLAUDE.md`,
add a `setup_profile` call to `install.sh`, a workspace check to
`profiles.zsh`, and a `.gitignore` exception for the new `CLAUDE.md`.

Editors and the desktop app don't go through the shell wrapper, so they use the
personal profile unless `CLAUDE_CONFIG_DIR` is set for them.

## Other global configs worth considering

Not set up yet, but easy to add as their own symlinked files in this topic:

- **Spinner tips** — `spinnerTipsEnabled` (bool) and `spinnerTipsOverride`
  (string) control the hint line under the spinner.
- **Output style** — `outputStyle` (e.g. `"Explanatory"`) adjusts response style.
- **keybindings** — `~/.claude/keybindings.json` for custom shortcuts / vim mode
  (`editorMode`).

### Do not check in

- `~/.claude.json` — OAuth tokens, MCP auth, and session state.
- `~/.claude/settings.local.json` — per-project personal overrides (gitignored).
