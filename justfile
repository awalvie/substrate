# uicheck: shared UI checks. Change this one line to switch to `github:awalvie/uicheck`.
uicheck := env("UICHECK", "path:/home/awalvie/code/lamp/uicheck")

# Check the UI: static checks, then browser checks if uicheck.json has a server and urls
audit:
    #!/usr/bin/env bash
    set -euo pipefail
    nix run {{uicheck}}#static -- .
    if [ -f uicheck.json ] && grep -q '"urls"' uicheck.json && grep -q '"server"' uicheck.json; then
        nix run {{uicheck}}#audit -- uicheck.json
    fi
