# <project>

<What it is, in one sentence.>

## Develop

```
nix develop      # dev shell
nix fmt          # format
nix flake check  # run checks
```

## Use this template

1. Replace `<project>` and the one-line summary in `README.md`, `CLAUDE.md` and `flake.nix`.
2. Add tools to `packages` in `flake.nix`.
3. Run `nix flake update` to get a new `flake.lock`.
4. Fill in `Conventions` and `Gotchas` in `CLAUDE.md`.
