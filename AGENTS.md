# AGENTS.md

<TODO(template): Orient a contributor to this project in one sentence.>

## Where to start

- Changing behavior or scope → [Overview](docs/overview.md)
- Changing how components interact → [Architecture](docs/architecture.md)
- Choosing checks for a change → [Testing](docs/testing.md)
- Preparing a PR or release → [Contributing](CONTRIBUTING.md)
- Changing visible UI → [Capture and inspect the result](docs/testing.md#visual-evidence)
  and embed it in the PR description before review, without waiting to be asked.
  Never upload secrets, private data or uninspected captures.
- Changing Claude Code hooks → [Hook configuration](.claude/settings.json)

Keep durable decisions in the repo, not only in session memory. Link new
procedures from the task that needs them. Keep safety limits here.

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

1. <TODO(template): State a rule a reviewer can check, e.g. only the store
   package writes to disk. Link design rationale rather than copying it.>

## Layout

<!-- Optional: delete this section if the tree is conventionally named. List
     only what a directory's name doesn't tell you. -->

- <TODO(template): e.g. `cmd/`> — <TODO(template): what's NOT obvious from the
  name; point at the package doc for detail rather than repeating it here>
