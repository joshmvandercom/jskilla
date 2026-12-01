# jskilla

Josh's agent skills, in the open Agent Skills format (one folder per skill, each with a `SKILL.md`).

| Skill | What it does |
|---|---|
| `root-fix` | Finds and fixes a bug's root cause with a small model team: Codex, Opus and Gemini investigate and compare, Opus fixes, Codex checks |
| `sabri` | Writes marketing emails in a brash, funny, numbers-heavy style that teaches one play per email, honest and permission-based |
| `team-build` | Builds a feature with a model team: Opus, Gemini and Grok propose and debate, Fable plans, Opus builds, Codex reviews, Opus fixes |
| `bastian` | Writes marketing emails in a quirky, one-line-at-a-time style built on open loops and trailing dots, honest and permission-based |
| `appleify` | Design polish pass: fixes inconsistent container widths, orphaned words and other alignment problems |
| `fill-me-in` | Catches you up on a workspace: detailed state of the work, then a 3-5 sentence plain-words summary of the feature |
| `grill-me` | Interviews you about a plan until every branch is resolved |
| `unslop` | Cuts AI tells from writing |
| `bruh` | Restates the last message in plain language |

## Install

### Link into Claude Code (local Conductor workspaces)

```bash
./install.sh
```

This links each skill into `~/.claude/skills`, so edits in this repo take effect everywhere without reinstalling. Start a new session, then run `/team-build <feature>`.

```bash
./install.sh check       # which CLIs team-build can reach
./install.sh uninstall   # remove the links
```

### As a Claude Code plugin

```
/plugin marketplace add schedulous/skills
/plugin install jskilla@jskilla
```

Plugin skills are namespaced: `/jskilla:team-build`.

## team-build requirements

Run it in a session whose model is Fable. It also needs these CLIs installed and signed in on the same machine:

- `agy` (Antigravity CLI, for Gemini)
- `grok`
- `codex`

Missing ones are reported and skipped; see the skill for the fallback rules.

## Adding a skill

Create `skills/<name>/SKILL.md` with `name` and `description` frontmatter, then run `./install.sh` again.
