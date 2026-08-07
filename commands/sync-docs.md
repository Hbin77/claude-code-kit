Update documentation to match current code state.

## Steps

1. Run `git diff --name-only HEAD~N` to see recent changes. Clamp N to the available history first so this doesn't fail on repos with fewer than 5 commits: `N=$(( $(git rev-list --count HEAD) - 1 )); [ $N -gt 5 ] && N=5`; if `N` is 0 (single commit), fall back to `git log --oneline` / `git show --stat` inspection.
2. Launch the `doc-updater` agent
3. Find related documentation for changed files
4. Update README, API docs, and inline documentation
5. Ensure examples in docs still work
6. Report what was updated

Scope: $ARGUMENTS
