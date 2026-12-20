# AGENTS.md

@CONTRIBUTING.md

Guidance for coding agents working in this repository. This is the repo's
single agent file: Claude Code (≥ 2.1.277) and other agent tools read it
directly, so there is no `CLAUDE.md`.

## What this is

<TODO(template): one-paragraph purpose — what this project is, who consumes
it, and the one architectural choice that most shapes the codebase.>

Full product requirements + design: [`docs/PRD.md`](docs/PRD.md). Read it
before structural changes. [`docs/TESTING.md`](docs/TESTING.md) holds the test
strategy; add further design docs under `docs/` as the project grows, with a
routing line here for each.

## Gotchas

- **Adding a `CLAUDE.md` looks harmless, but it hides this file.** Under
  Claude Code's default settings, a `CLAUDE.md` (or `.claude/CLAUDE.md`,
  `CLAUDE.local.md`) in the repo or any parent directory makes Claude Code
  ignore `AGENTS.md`. Put agent guidance here instead. If your checkout sits
  under a directory with its own `CLAUDE.md`, set Project instructions to
  `claude-md-and-agents-md` (`/config`) so both load.
- <TODO(template): each entry is something the code teaches an agent WRONG —
  a safe-looking call with a surprising side effect, a setting that is
  silently ignored, a value that must change in two places. If reading the
  code makes it obvious, it doesn't belong here.>

## Architecture invariants (violations are bugs)

1. **Example — state it as a rule, not a description.** "The CLI never writes
   to storage directly; all writes go through the `store` package" is an
   invariant. "The CLI has a store package" is not — it doesn't say what
   breaks if violated.
2. <TODO(template): a second invariant specific to this project, or delete
   this line if one example doesn't yet have a pair.>

## Design discipline

- **Opinions are config.** Before hardcoding a behavior, ask: config default,
  plugin, or genuinely core? A value a user might reasonably change becomes a
  default, never a literal.
- <TODO(template): project-specific discipline rules, if any.>

## Commands

```bash
<TODO(template): run/serve/demo commands unique to this codebase — e.g. how
to start it locally against fixtures. Build/test/lint live in CONTRIBUTING.md
and arrive via the @import above; don't restate them here.>
```

## Layout

<!-- Optional: delete this section if the tree is conventionally named. List
     only what a directory's name doesn't tell you. -->

- <TODO(template): e.g. `cmd/`> — <TODO(template): what's NOT obvious from the
  name; point at the package doc for detail rather than repeating it here>

## Hooks

Claude Code hooks are in `.claude/hooks/` — see the Hook Overview section in
`README.md` for the full table and output rules.
