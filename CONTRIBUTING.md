# Contributing to <TODO(template): project name>

<TODO(template): one-line description of what this project is.> All changes
go through the workflow below.

## Prerequisites

<TODO(template): language/runtime version and required tools — e.g. "Go ≥
1.25 and `golangci-lint`.">

Open the [devcontainer](.devcontainer/devcontainer.json) or install the tools locally.
Run `pre-commit install` to enable the repository hooks.

## Before you open a PR

- Use the [testing guide](docs/testing.md) to choose checks for each affected
  surface. State what you ran or tried, what happened and what remains unverified.
- Update affected guides, package docs and task links in the same PR.

## Branching & commits

- Branch off `main`; never commit directly to `main`.
- Use [Conventional Commits](https://www.conventionalcommits.org/) prefixes (`feat:`, `fix:`, `docs:`, `chore:`, `refactor:`, `test:`, …).
- Sign your commits where possible (`git commit -S`).
- Keep each PR focused; delete dead code rather than commenting it out.

## Pull requests

- Open the PR against `main`.
- For visible UI changes, include [visual evidence](docs/testing.md#visual-evidence)
  in the PR description before requesting review. Refresh it if the result
  changes. If capture, inspection or attachment is unsafe or unavailable, give
  the reason, exact steps to reproduce the view and checks performed instead.
  This is a review aid, not a merge gate. Skip it for nonvisual changes.
- The [CI workflow](.github/workflows/ci.yml) reports **CI** on PRs to `main`.
  Requiring that check is a separate branch ruleset setting.
- An automated code review runs on each PR; address and resolve its threads like any other review.
- Wait for green CI and resolve **all** review threads before merging.

## Releases

[Auto Release](.github/workflows/auto-release.yml) reads the merged PR's label:
`semver:major`, `semver:minor` or `semver:patch` picks the bump; `semver:none`
skips publishing. Without a label the default is patch, including pushes without
an associated PR. The initial push to a generated repo and pushes to the template
itself don't release. See the workflow header for lookup failures and edge cases.

Run Auto Release manually with `dry_run` to preview the version and notes without
tagging. Otherwise [Release](.github/workflows/release.yml) publishes the `vX.Y.Z`
tag and GitHub release with AI-generated notes.
