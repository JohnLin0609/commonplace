# Multi-Vault Operation

How to manage multiple vaults from one skill installation.

## Mental model

- The skill stores **one config** at `~/.claude/skills/commonplace/config.json` per machine
- Config can list multiple vaults under `vaults: { ... }`
- Exactly one vault is `active` at any time (the value of `config.active`)
- Switching is **persistent** — sticks across Claude Code sessions until you switch again

## Initial state (single vault)

After running setup with one vault, your config looks like:

```json
{
  "vaults": {
    "default": {
      "path": "/home/me/code/obsidian-vault",
      "label": "personal notes"
    }
  },
  "active": "default"
}
```

You don't need to do anything to "use" the default vault — it's automatic.

## Adding another vault

Trigger by saying:

> "add a new vault called work at /home/me/code/work-notes"

Or:

> "I have a separate vault for work notes at <path>. Add it."

The skill walks through the same validation as setup (checks the path has `.specify/memory/constitution.md`). After adding, it asks whether to switch active to the new vault. Default answer is **no** — additions don't auto-switch.

After adding:

```json
{
  "vaults": {
    "default": {
      "path": "/home/me/code/obsidian-vault",
      "label": "personal notes"
    },
    "work": {
      "path": "/home/me/code/work-notes",
      "label": "work notes"
    }
  },
  "active": "default"
}
```

## Switching

Persistent switch:

> "use work"
> "switch to work"
> `/commonplace use work`

The skill updates `config.active` to `"work"`. From this point until the next switch, every operation goes to the work vault.

## Listing & status

```
list vaults           → table of all configured vaults
which vault am I on   → current active + path + last commit
```

## Removing a vault

> "remove vault reading"

Removes the entry from config. **Does not delete files** at the vault path — those remain on disk untouched. If `reading` was active, the skill asks which vault to make active instead.

## Cross-machine considerations

Each machine has its own `config.json`. They are not synced via git (the config is per-machine because paths differ). On a second machine, run setup independently:

- Linux machine config: `/home/you/.claude/skills/commonplace/config.json` → points to `/home/you/code/obsidian-vault`
- Windows machine config: `C:\Users\you\.claude\skills\commonplace\config.json` → points to `C:\Users\you\code\obsidian-vault`

Both configs can have the same vault nicknames (`default`, `work`) pointing at the local clone of each shared git repo.

## When to use multiple vaults

- **Different audiences**: personal notes vs. team-shared knowledge
- **Different sensitivity levels**: open-source contributions vs. private journal
- **Different velocity**: a daily-notes vault vs. a slow-burn deep-research vault
- **Different repos**: one per project that has substantial knowledge

## When NOT to use multiple vaults

- Just because content "feels different". Tags and folders inside one vault handle that fine.
- To avoid having to write specs. (You'd lose the SDD discipline that's the whole point.)
- For temporary scratch space. Use the inbox folder inside your default vault.

## Common pitfall: cross-vault links

`[[]]` wiki links don't span vaults. If you have a permanent note in vault `personal` that needs to reference content in vault `work`, you cannot use `[[]]`. Options:

- Use a real URL/path reference instead
- Copy the relevant content into the linking vault
- Reconsider whether the two vaults should really be merged

This is a structural cost of multi-vault. Plan accordingly.
