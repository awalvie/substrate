# uicheck: shared UI checks. Change this one line to switch to `github:awalvie/uicheck`.
uicheck := env("UICHECK", "path:/home/awalvie/code/lamp/uicheck")

# Check the UI: static checks, then browser checks if uicheck.json has a server and urls
audit:
    #!/usr/bin/env bash
    set -euo pipefail
    rc=0
    nix run {{uicheck}}#static -- . || rc=1
    if [ -f uicheck.json ] && grep -q '"urls"' uicheck.json && grep -q '"server"' uicheck.json; then
        nix run {{uicheck}}#audit -- uicheck.json || rc=1
    fi
    exit $rc
