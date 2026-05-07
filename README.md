# commonplace

A digital [commonplace book](https://en.wikipedia.org/wiki/Commonplace_book) for the [Claude Code](https://docs.claude.com/en/docs/claude-code/overview) era. A [Claude Code](https://docs.claude.com/en/docs/claude-code/overview) skill that turns any directory into a Spec-Driven knowledge vault and operates on it from anywhere.

Combines the audit-trail discipline of [Spec Kit](https://github.com/github/spec-kit) with the centuries-old practice of keeping a *commonplace book* — a personal repository of quotes, observations, and developing thoughts. Every structural change leaves a paper trail; every fragment is one git commit.

---

## What it does

- **Three-tier classification** for incoming content:
  - Tier 1 — fleeting fragments → direct commit
  - Tier 2 — articles, sources, Claude.ai dialogues → spec + plan + execute
  - Tier 3 — major rewrites → full Spec Kit phase flow (spec → clarify → plan → tasks → analyze → implement)
- **Constitution** (5 inviolable principles) at the top of the hierarchy
- **Global mode**: invoke from any working directory; the skill resolves the active vault from a per-machine config
- **Multi-vault** support; persistent switching via `use <name>`
- **Git-native**: every meaningful action is a commit; major work happens on short-lived branches that squash-merge
- **Obsidian-compatible**: the vault is just a folder of markdown files with `[[wiki links]]` and YAML frontmatter

---

## Architecture at a glance

```
Machine (Linux / Mac / Windows-with-Git-Bash)
│
├── ~/.claude/skills/commonplace/        ← THIS REPO (the skill)
│   ├── SKILL.md                             ← router (loaded by Claude Code)
│   ├── config.json                          ← YOUR vaults (gitignored, per-machine)
│   ├── lib/                                 ← per-operation playbooks
│   ├── reference/                           ← background docs
│   ├── scripts/init-vault.sh                ← scaffolding
│   └── templates/                           ← copied into each vault at init
│
└── <wherever-you-want>/your-vault/          ← THE VAULT (separate git repo)
    ├── CLAUDE.md, AGENTS.md, README.md
    ├── .specify/memory/constitution.md      ← supreme document
    ├── .specify/{specs,archive,templates}
    ├── .claude/commands/                    ← also work when cd'd into vault
    ├── 10-daily/, 20-literature/, 30-permanent/, ...
    └── templates/
```

Two separate git repos:

1. **The skill** (this repo) — the toolkit. Versioned, cloneable to any number of machines.
2. **The vault(s)** — your actual knowledge content. Each is its own repo; you can have multiple.

The skill's `config.json` lists vault paths per-machine and is gitignored — different machines have different absolute paths but can point to the same logical content (cloned independently from the vault's own repo).

---

## Installation

### Recommended: clone this repo

**Linux / macOS / WSL**

```bash
git clone https://github.com/<your-username>/commonplace.git ~/.claude/skills/commonplace
chmod +x ~/.claude/skills/commonplace/scripts/*.sh
chmod +x ~/.claude/skills/commonplace/templates/specify-tree/scripts/*.sh
```

**Windows (Git Bash)** — PowerShell users: open Git Bash for the install:

```bash
git clone https://github.com/<your-username>/commonplace.git "$USERPROFILE/.claude/skills/commonplace"
# chmod is unnecessary on NTFS; Git Bash runs .sh regardless
```

### Alternative: download zip

Grab a release zip and extract into `~/.claude/skills/`. See [INSTALL.md](INSTALL.md) for details.

---

## First use — automatic setup wizard

In **any** directory, start Claude Code:

```bash
claude
```

Then say something like:

> Log this: testing the new vault setup

The skill detects there's no `config.json` and walks you through:

1. "Existing initialized vault, or create a new one?"
2. Asks for the absolute path
3. Validates (or scaffolds via `init-vault.sh`)
4. Asks for a nickname (default: `default`)
5. Writes `config.json` and resumes your original request

After that, daily use is from anywhere — see below.

---

## Daily use

You're free of `cd`. From any directory, after starting `claude`:

| Intent | What you say |
|--------|--------------|
| Quick fragment (Tier 1) | "log: ECS hot-reload race condition — listeners reattach but state survives" |
| Ingest a Claude.ai dialogue (Tier 2) | "spec this: https://claude.ai/share/abc-123" |
| Ingest an article (Tier 2) | "save this article: ..." (paste content or URL) |
| Major rewrite (Tier 3) | "rewrite my habit-formation note as a four-step model" → Claude proposes Tier 3 → you confirm |
| Promote a daily fragment | "promote yesterday's atomic-habits fragment" |
| Switch vault | "use work" (sticks until next switch) |
| Status | "what vault am I on" |
| Add a vault | "add a new vault called work at /home/me/code/work-notes" |

Every operation tells you which vault it touched, what changed, and where it landed.

---

## Multi-machine setup

Configs are per-machine. Each machine independently knows where its local clone of the vault lives.

**On Linux:**

```bash
# Install the skill
git clone https://github.com/<you>/commonplace.git ~/.claude/skills/commonplace
chmod +x ~/.claude/skills/commonplace/scripts/*.sh
chmod +x ~/.claude/skills/commonplace/templates/specify-tree/scripts/*.sh

# Clone your vault
mkdir -p ~/code
git clone git@github.com:<you>/your-vault.git ~/code/your-vault

# Run the setup wizard from any directory:
claude
> log: hello from linux
# ... wizard asks for vault path, you give /home/<you>/code/your-vault
```

**On Windows (Git Bash):**

```bash
git clone https://github.com/<you>/commonplace.git "$USERPROFILE/.claude/skills/commonplace"

mkdir -p "$USERPROFILE/code"
git clone git@github.com:<you>/your-vault.git "$USERPROFILE/code/your-vault"

claude
> log: hello from windows
# ... wizard, you give C:/Users/<you>/code/your-vault
```

Both machines now have:

- Same skill code (synced via this repo)
- Same vault content (synced via the vault's own repo with `git pull` / `git push`)
- Different `config.json` paths (per-machine, gitignored)

---

## Constitution

Each vault has its own `.specify/memory/constitution.md`. Five principles, never violated:

1. **Conservative first** — Claude proposes before modifying; you confirm
2. **Two-layer architecture** — `20-literature/` and `30-permanent/` never merge
3. **No unsolicited file creation** — new note files always require your approval
4. **Real links only** — every `[[]]` target verified to exist before writing
5. **Intent before action** — structural changes require a written spec

The skill defers to the vault's constitution if there's any conflict with skill-level instructions.

See [reference/](commonplace/reference/) (after install) or `templates/specify-tree/memory/constitution.md` (in this repo) for the canonical text.

---

## Updating the skill

```bash
cd ~/.claude/skills/commonplace
git pull
```

`config.json` is gitignored, so it survives `git pull`. If a `git pull` introduces conflicts (you've locally modified skill files), resolve them like any git conflict.

For breaking changes that affect already-initialized vaults (rare), see [reference/upgrade.md](commonplace/reference/upgrade.md).

---

## Customization

You're encouraged to fork and modify. Common customization points:

- **Vault folder structure**: edit `templates/vault-root/CLAUDE.md` and `scripts/init-vault.sh` (the `mkdir -p` line)
- **Constitution principles**: edit `templates/specify-tree/memory/constitution.md`
- **Note templates**: edit files under `templates/note-templates/`
- **Spec phases**: edit files under `templates/specify-tree/templates/`
- **Tier classification rules**: edit `reference/tier-classification.md` and the operational `lib/log-fragment.md`, `lib/start-spec.md`

When customizing:

- The vault's per-vault copies (in `<vault>/CLAUDE.md` etc.) are NOT auto-updated when you change templates here. Re-running init creates a fresh vault from current templates; existing vaults need manual diff-and-merge — see `reference/upgrade.md`.
- Constitution changes are sacred — when you edit one, commit message starts with `[CONSTITUTION CHANGE]`.

---

## Documentation index

After install, all detail docs live inside the skill folder:

- [`INSTALL.md`](INSTALL.md) — full install instructions including troubleshooting
- [`SKILL.md`](SKILL.md) — the routing logic Claude reads
- [`lib/`](lib/) — per-operation playbooks (one per intent type)
- [`reference/`](reference/) — workflow, tier classification, dialogue subtype, multi-vault, examples, upgrade

---

## License

Personal use. Fork freely; no warranty. If you publish your fork, attribute is appreciated but not required.

---

## Acknowledgements

- [Spec Kit](https://github.com/github/spec-kit) for the SDD methodology that inspired this
- [Obsidian](https://obsidian.md/) for the markdown-vault model
- [Claude Code](https://claude.com/claude-code) for the agentic environment this runs in
