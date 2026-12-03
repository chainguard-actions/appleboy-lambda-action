<!-- markdownlint-disable -->

# Hardening Report: appleboy--lambda-action/v0.1.9

> This file was generated automatically by the hardening agent.

**Policy SHA:** `374911c4be584df24e6da57af2d990570ef0f859`

**Test Policy SHA:** `843adf9e4b8f85d0c08b27b9d0b09dd094b54702`

**Harden Agent Version:** `2`

Action **appleboy--lambda-action/v0.1.9** was hardened automatically. 1 finding(s) were identified and resolved across 1 iteration(s).

## Findings Fixed

### script-injection (severity: high)

Rule (b): entrypoint.sh passes the container's arguments to a shell for a second round of parsing: `sh -c "/bin/drone-lambda $*"`. $* joins all arguments into one unquoted string, and sh -c then parses it again. Any argument passed to the container that contains ;, |, &, backticks or $(...) runs as a shell command. action.yml declares no runs.args, but a calling workflow can supply arguments through `with: args`, and that data is workflow-controlled. Fix: drop the extra shell and run the binary directly with quoted arguments, e.g. `exec /bin/drone-lambda "$@"`.

Locations:

- `entrypoint.sh:5`

## Iteration Notes

### Iteration 1

**Fixes applied:** script-injection

**Notes:**

In entrypoint.sh, replaced `sh -c "/bin/drone-lambda $*"` with `exec /bin/drone-lambda "$@"`. Container arguments now go straight to the binary, each kept as a separate quoted argument, so no second shell parses them. The script still uses #!/bin/sh and stays POSIX. action.yml declares no runs.args and passes every input as an INPUT_* environment variable, so in normal use the binary behaves as before.

