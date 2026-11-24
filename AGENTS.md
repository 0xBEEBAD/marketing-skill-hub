# AGENTS.md

Guidance for AI agents (and humans) working in this repository.

## What this repo is

A library of Agent Skills for overseas marketing (default market: United States). Each skill lives in `skills/<name>/`.

## Structure of a skill

```
skills/<name>/
├── SKILL.md       # Short entry point: frontmatter, context, routing table, core rules, related skills
├── SKILL.zh.md    # Chinese version for human readers
├── references/    # Detailed playbooks, templates, worked examples (read on demand)
└── scripts/       # Optional helper scripts
```

## Conventions

- `name` in frontmatter must match the folder name; lowercase, hyphenated.
- `description` says what the skill does and when to use it, with the words users actually type (English and Chinese terms such as 开发信 or 复盘 are welcome). Keep it concise (under ~500–600 characters) so the catalog stays lightweight.
- Keep `SKILL.md` short (under ~80 lines) with a consistent structure: `## Gather context first`, `## What to do` routing table, `## How to work`, `## Core rules`, `## Related skills`. Put depth in `references/`.
- Keep `SKILL.zh.md` as a concise Chinese guide and index pointing to `references/` rather than duplicating full playbooks.
- `references/` files may be in English or Chinese; if written in Chinese, include an English `> For agents:` guidance line at the top so agents know when and how to apply it.
- Every `SKILL.md` reads `.agents/product-context.md` first (template in `skills/growth-strategy/references/product-context-template.md`).
- Worked examples use the fictional brands **CoreSeat** (B2C seat cushion) and **Brightwell Drinkware** (B2B manufacturer). Never use real brands as examples of what to copy.
- Write instructions to the agent in the imperative. Be specific with numbers, and mark platform details that change often.
- Compliance first: no content that helps cloak pages, farm accounts, fake reviews or evade bans.
- Original content only. Never copy text from other repositories; reuse ideas, not wording.

## Before committing

Run `bash scripts/validate-skills.sh`. It checks frontmatter, names, Chinese versions and reference links.
