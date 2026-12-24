# Testing

Use a disposable checkout for changes to the scaffold. Start with the rows
that match the change; follow the links for details.

| Change | Check | Expected result |
|---|---|---|
| Documentation | Open the [agent map](../AGENTS.md), follow **Testing**, then follow **CI workflow** in the Customization gate row. | The first link opens `docs/testing.md`; the second opens `.github/workflows/ci.yml` containing the `template-placeholders` job. |
| Workflow YAML | Run `pre-commit run --all-files` with pre-commit installed. | YAML and file hygiene checks pass. This does not run Actions. |
| Customization gate | In an authorized, fully customized test repo, open a PR with one tracked `TODO(template)` marker outside the [CI workflow](../.github/workflows/ci.yml), then remove it. | **Template placeholders** reports the path and fails, then passes on the next push. The job is skipped in the template repo. |

The **Test** job does not exercise application behavior until you configure it.
Keep a regression test or repeatable scenario for each bug fix.

<!-- TODO(template): Replace these rows with your actual checks, fixtures, CI triggers and limits. For UI, include the client, interaction and visible result. -->
