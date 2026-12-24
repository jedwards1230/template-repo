# Architecture

GitHub copies the scaffold into a new, independent repository. The generated
repo owns its workflows; later template changes don't propagate to it.

[CI](../.github/workflows/ci.yml) checks customization markers in generated
repos but skips that job here. Otherwise the instructions meant for the next
maintainer would prevent changes to the template itself.

<!-- TODO(template): Replace this example with one important flow, boundary and reason. -->
