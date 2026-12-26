# template-repo

Starter template for Claude Code-ready repositories. Provides a minimal,
opinionated scaffold that works in both local devcontainers and Claude Code Web
(ephemeral containers).

## What's Included

```
.claude/
  settings.json          # Minimal read-only permissions
.devcontainer/
  devcontainer.json      # VS Code devcontainer config
  entrypoint.sh          # Runs on container start (secrets, deps, git config)
  Dockerfile             # Base image with git, curl, jq, yq, ca-certificates
.github/
  dependabot.yml         # Weekly grouped updates for GitHub Actions + the devcontainer image
  workflows/
    ci.yml               # Test stub (fails until you replace it) + template-placeholders gate
    build.yml            # Docker build + push to GHCR (skipped until a root Dockerfile exists)
    auto-release.yml     # Release on merge to main, bump picked from semver:* labels
    release.yml          # Tag + GitHub release (called by auto-release.yml, or manual)
    claude-pr-review.yml # AI code review on PRs
docs/
  overview.md            # Audience, outcome and scope
  architecture.md        # A key flow and why its boundary matters
  testing.md             # What to check, expected results and limits
.gitignore               # Common patterns + .claude/settings.local.json
.pre-commit-config.yaml  # trailing-whitespace, end-of-file, check-yaml, etc.
AGENTS.md                # Agent instructions (Claude Code and others) — a map, not a manual
CONTRIBUTING.md          # Getting started, checks, PR and release process
LICENSE                  # MIT; check it before you publish (see Quick Setup)
README.md                # This file
```

## Quick Setup

1. Copy this template into your new repo
2. Adapt `AGENTS.md`, `CONTRIBUTING.md` and the three examples in `docs/`.
   A few lines per topic are enough. Link tasks to the right guide; add a
   separate page only when someone would read it independently. Keep safety
   rules in `AGENTS.md`. Don't add a `CLAUDE.md` that shadows it.
   Replace the markers described in [Placeholder Gate](#placeholder-gate).
3. Check `LICENSE`: it is copied into your repo as MIT with the template's
   year and copyright holder. Update both, or replace or delete the file if MIT
   isn't what you want. The placeholder gate doesn't check it
4. Edit `.devcontainer/Dockerfile` to add your language toolchain
5. Edit `.devcontainer/entrypoint.sh` to install dependencies and fetch secrets
6. Replace the **Test** step in `.github/workflows/ci.yml`. It fails in your
   repo until you do
7. Install pre-commit (`pip install pre-commit`) then run `pre-commit install` to enable git hooks

## GitHub Actions Workflows

| Workflow | Trigger | Purpose |
|----------|---------|---------|
| `ci.yml` | Push to main, PRs | Test + lint stub, placeholder gate, and gate job for branch protection |
| `build.yml` | Push to main, tags | Docker build + push to GHCR with metadata tags; skipped with a notice until the repo has a root `Dockerfile` (`.devcontainer/Dockerfile` doesn't count) |
| `auto-release.yml` | Push to main, `workflow_dispatch` | Reads the merged PR's `semver:*` label, calls `release.yml`; skips `semver:none`, a generated repo's first commit, and pushes to the template repo |
| `release.yml` | Called by `auto-release.yml` or `workflow_dispatch` | Compute semver, create tag + GitHub release |
| `claude-pr-review.yml` | PRs (opened, sync, ready, reopened) | AI code review via Claude |

The CI workflow's `test` job is a language-agnostic stub with commented
examples for Go, Node/Bun, and Python. In generated repos it fails until you
replace its last step with real checks, so an unconfigured repo can't report
green tests. It passes in `jedwards1230/template-repo`.

## Placeholder Gate

In generated repos, `ci.yml` fails the `template-placeholders` job if any
tracked file except `ci.yml` itself still contains `TODO(template)`. Replace
this README and customize the marked examples, including HTML comments in
`docs/`. The job is skipped in `jedwards1230/template-repo`.

Use the same marker for any new placeholder you add so the gate keeps
catching it.

## Releases

See [release policy](CONTRIBUTING.md#releases) before merging. By default,
merges to `main` in generated repositories publish a patch release.

A generated repo gets the template's files, not its labels: it starts with
GitHub's default label set, so create the `semver:*` labels once after
generating it:

```bash
for l in major:B60205 minor:FBCA04 patch:0E8A16 none:C2E0C6; do gh label create "semver:${l%%:*}" --color "${l#*:}" --force; done
```

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md) for checks, PRs and releases.

## License

[MIT](LICENSE)
