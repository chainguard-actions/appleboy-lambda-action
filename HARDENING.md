<!-- markdownlint-disable -->

# Hardening Report: appleboy--lambda-action/v0.2.0

> This file was generated automatically by the hardening agent.

**Policy SHA:** `374911c4be584df24e6da57af2d990570ef0f859`

**Test Policy SHA:** `843adf9e4b8f85d0c08b27b9d0b09dd094b54702`

**Harden Agent Version:** `2`

Action **appleboy--lambda-action/v0.2.0** was hardened automatically. 0 finding(s) were identified and resolved across 1 iteration(s).

## Iteration Notes

### Iteration 1

**Fixes applied:** script-injection

**Notes:**

entrypoint.sh: replaced `sh -c "/bin/drone-lambda $*"` with `exec /bin/drone-lambda "$@"` so container args are passed as argv without being re-parsed by a shell. Also pinned the Dockerfile base image ghcr.io/appleboy/drone-lambda:1.3.9 to its sha256 digest.

