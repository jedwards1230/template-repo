# Testing

Use a disposable checkout for changes to the scaffold. Start with the rows
that match the change; follow the links for details.

| Change | Check | Expected result |
|---|---|---|
| Documentation | Open the [agent map](../AGENTS.md), follow **Testing**, then follow **CI workflow** in the Customization gate row. | The first link opens `docs/testing.md`; the second opens `.github/workflows/ci.yml` containing the `template-placeholders` job. |
| Workflow YAML | Run `pre-commit run --all-files` with pre-commit installed. | YAML and file hygiene checks pass. This does not run Actions. |
| Customization gate | In an authorized, fully customized test repo, open a PR with one tracked `TODO(template)` marker outside the [CI workflow](../.github/workflows/ci.yml), then remove it. | **Template placeholders** reports the path and fails, then passes on the next push. The job is skipped in the template repo. |

The **Test** job fails in generated repos until you replace its placeholder step
with real checks. In the template repo it passes without testing anything.
Keep a regression test or repeatable scenario for each bug fix.

<!-- TODO(template): Replace these rows with your actual checks, fixtures, CI triggers and limits. For UI, include the client, interaction and visible result. -->

## Visual evidence

If your project has a UI, document its launch command, safe fixtures and
capture tools here. For a visible change:

1. Run the changed code with representative, sanitized data. Capture the actual
   result in the browser, app window, terminal or on the device. Label the
   environment; distinguish a simulator or faithful render from real hardware.
2. Show the affected layouts and states, not a fixed number of screenshots.
   For fixes, show before and after when practical. Record motion when a still
   misses the behavior.
3. Open each image or play the recording in a visual viewer before uploading.
   Check the intended result, clipping, readability and sensitive details.
   Don't claim a visual check from test output alone.
4. Paste or drag approved captures into GitHub's PR description editor. Keep
   the generated embed or video URL, add descriptive alt text or captions and
   check the preview. Don't use unrelated upload sites. If any step is blocked,
   use the [PR fallback](../CONTRIBUTING.md#pull-requests).
