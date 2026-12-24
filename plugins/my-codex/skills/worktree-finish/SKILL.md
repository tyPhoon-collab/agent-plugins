---
name: worktree-finish
description: Finish an explicitly approved Worktrunk feature worktree with a non-squashing merge and automatic cleanup.
---

# Worktree Finish

Use only after the user explicitly asks to finish or merge the current feature
worktree.

If there are uncommitted changes in the feature worktree, commit them first
(following the `commit-message` skill). Then run this against the feature
worktree path, not the default or target worktree:

```sh
wt -C <feature-worktree-path> merge --no-commit --no-squash
# For a non-default target branch:
wt -C <feature-worktree-path> merge <target-branch> --no-commit --no-squash
```

This keeps existing commits, lets Worktrunk perform its normal rebase and
fast-forward merge, and removes the completed worktree. Stop and report any
failure. If it succeeds, do not run additional verification commands. Do not
resolve conflicts or use `wt remove -f` or `wt remove -D`.

For creating or moving worktrees, use the `worktree-switch` skill. For periodic review
and batch cleanup, use the `worktree-cleanup` skill.
