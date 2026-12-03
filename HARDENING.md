<!-- markdownlint-disable -->

# Hardening Report: appleboy--lambda-action/v0.1.8

> This file was generated automatically by the hardening agent.

**Policy SHA:** `374911c4be584df24e6da57af2d990570ef0f859`

**Test Policy SHA:** `843adf9e4b8f85d0c08b27b9d0b09dd094b54702`

**Harden Agent Version:** `2`

Action **appleboy--lambda-action/v0.1.8** was hardened automatically. 3 finding(s) were identified and resolved across 1 iteration(s).

## Findings Fixed

### script-injection (severity: high)

The Docker action's entrypoint script passes its arguments to a shell with `sh -c "/bin/drone-lambda $*"`. Using `$*` joins the arguments into one string, and `sh -c` then parses that string as a command, so any `;`, `|`, `&`, backticks or `$(...)` in an argument runs as shell code. action.yml currently declares no runs.args, so nothing reaches this path by default. But a calling workflow can supply arguments through the documented `with: args` override for Docker actions, and those would be evaluated. Fix: run the binary directly with quoted arguments, e.g. `exec /bin/drone-lambda "$@"`.

Locations:

- `entrypoint.sh:5`

### unpinned-uses (severity: high)

Carried forward from this version's previous harden, which fixed it; fix it again unless the code no longer has the problem. The Dockerfile uses a mutable image tag `ghcr.io/appleboy/drone-lambda:1.3.5` instead of a SHA digest. Since action.yml uses `runs.using: 'docker'` with `image: 'Dockerfile'`, this base image is pulled at build time and is subject to supply-chain attacks if the tag is overwritten. It should be pinned to a full SHA256 digest, e.g. `ghcr.io/appleboy/drone-lambda@sha256:<64-hex-char-digest> # 1.3.5`.

Locations:

- `Dockerfile:1`

### prior-fix (severity: high)

Carried forward from this version's previous harden, which fixed it; fix it again unless the code no longer has the problem. The previous harden changed Dockerfile without recording a finding for it, and this analysis reported nothing there. Re-apply its security changes unless the code no longer needs them. The previous patch:
```diff
diff --git a/Dockerfile b/Dockerfile
index 9274eb6..24c7e27 100644
--- a/Dockerfile
+++ b/Dockerfile
@@ -1,4 +1,4 @@
-FROM ghcr.io/appleboy/drone-lambda:1.3.5
+FROM ghcr.io/appleboy/drone-lambda@sha256:032c5951365ca4e4e376c74eb41cf699413618696eed0111e5cc00d6eec0fbc3 # 1.3.5
 
 COPY entrypoint.sh /entrypoint.sh
 RUN chmod +x /entrypoint.sh

```

Locations:

- `Dockerfile`

## Iteration Notes

### Iteration 1

**Fixes applied:** script-injection, unpinned-uses, prior-fix

**Notes:**

entrypoint.sh: replaced sh -c "/bin/drone-lambda $*" with exec /bin/drone-lambda "$@" (POSIX sh, no eval; action declares no runs.args and drone-lambda reads INPUT_* env vars, so behavior unchanged). Dockerfile: pinned base image to ghcr.io/appleboy/drone-lambda:1.3.5@sha256:032c5951365ca4e4e376c74eb41cf699413618696eed0111e5cc00d6eec0fbc3 (digest verified via lookup, matches prior harden; tag kept inline).

