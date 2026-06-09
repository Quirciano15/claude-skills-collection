# Claude Skills Collection

A small set of **Claude Code skills** I use for SEO and AI-search work — packaged so you can drop them into your own setup.

> [Claude Code skills](https://docs.claude.com/en/docs/claude-code/skills) are user-invocable instructions Claude loads on demand (`/skill-name`). They live in `~/.claude/skills/<name>/SKILL.md` (or `.claude/skills/` per project) and turn vague prompts into a tested workflow.

## Skills included

| Skill | What it does | Trigger |
|---|---|---|
| [`seo-audit`](./skills/seo-audit) | Full technical + on-page SEO audit on any URL. Pulls PageSpeed, robots, sitemap, OG/Twitter, structured data and produces a prioritized report. | `/seo-audit <url>` or "audit my site" |
| [`keyword-research`](./skills/keyword-research) | Keyword research via the SemRush API — search volume, KD, intent, topic clusters, content gaps. Requires `SEMRUSH_API_KEY`. | `/keyword-research <topic>` or "find keywords for X" |
| [`geo-query-finder`](./skills/geo-query-finder) | Find which ChatGPT-search queries surface a given brand. Uses DataForSEO LLM mentions first, then falls back to OpenAI to test long-tail queries. | `/geo-query-finder <brand>` |

## Install

### Option 1 — Copy with the installer

```bash
git clone https://github.com/Quirciano15/claude-skills-collection.git
cd claude-skills-collection
./install.sh                          # all skills
./install.sh seo-audit                # selected
```

### Option 2 — Symlink (recommended if you want to track upstream updates)

```bash
mkdir -p ~/.claude/skills
ln -s "$(pwd)/skills/seo-audit" ~/.claude/skills/seo-audit
```

### Option 3 — Per-project

```bash
mkdir -p .claude/skills
cp -R /path/to/claude-skills-collection/skills/seo-audit .claude/skills/
```

After installing, start a new Claude Code session and run `/help` to see the skill listed under user-invocable skills.

## Required credentials

Some skills hit paid APIs. Set the env vars they expect (each skill documents what it needs):

| Skill | Env vars |
|---|---|
| `seo-audit` | none (uses public PageSpeed endpoint) |
| `keyword-research` | `SEMRUSH_API_KEY` |
| `geo-query-finder` | `DATAFORSEO_LOGIN`, `DATAFORSEO_PASSWORD`, `OPENAI_API_KEY` |

You can put them in `~/.claude/.env.global` so all sessions inherit them.

## Why a collection repo?

Skills are easy to write and easy to lose track of. Keeping them here:

- gives them a single source of truth versioned alongside notes,
- makes it trivial to share a battle-tested workflow with someone instead of pasting prompts,
- forces the discipline of writing skills as **documented contracts** rather than scratch prompts.

If you build on top of these, PRs and issues are welcome.

## Author

**Alberto Quirce** — [albertoquirce.dev](https://albertoquirce.dev) · [@Quirciano15](https://github.com/Quirciano15)

## License

MIT — see [LICENSE](./LICENSE).
