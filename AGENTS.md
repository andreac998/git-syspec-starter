# AGENTS.md

## 1. Setup & Build Commands
- Document exact install, build, and local run commands here (omit redundant README prose).

## 2. Testing, Verification & Retry Limits
- Run unit tests: `<command>`
- Run targeted test: `<command>`
- **Anti-loop rule:** If tests fail, inspect the stack trace, fix root causes, and retry at most 2 times before stopping to ask a human.

## 3. Architecture & Module Boundaries
- Document directory ownership, allowed dependency directions, and architectural boundaries that cannot be guessed from syntax alone.

## 4. Code Quality & Security Constraints
- List hard invariants (forbidden dependencies, error handling contract, atomic I/O, secret handling, cross-OS rules).

## 5. Git Workflow, Commit Style & Change Size
- Use Conventional Commits: `<type>(<scope>): <imperative summary>` (<= 72 chars, imperative English, no trailing period).
- Keep commits atomic (one logical change per commit); avoid mixing unrelated refactors with feature work.
- Never force-push published history, bypass hooks (`--no-verify`), or run destructive Git commands (`git reset --hard`, `git clean -fd`) without explicit user confirmation.

<!-- syspec:start -->
## git-syspec Operational Protocol

This repository uses `git-syspec` to keep code synchronized with canonical specifications (`.syspec.json`).

1. **Task Start:** Run `git syspec drift --json` before editing code. Do not silently mutate the pinned specification ref mid-task.
2. **Lifecycle, Drift Handling & Cross-Session Anti-Loop:**
   - Read specifications reported as `SPEC_DRIFT` or `UNKNOWN` before implementing. Respect specifications already in `BUILDING` status owned by another team member (use `git syspec start --spec <specPath> --stage` when claiming work).
   - Treat `CODE_SHIFTED`, `REVERTED_COMMIT`, and `UNMERGED_COMMIT` as heuristic/informational signals to evaluate, not automatic blockers.
   - Inspect `openProposals` in `drift --json` before proposing changes so pending proposals are never duplicated across sessions.
   - Ask the developer for confirmation on structural anomalies (`SPEC_REMOVED`, `COMMIT_ORPHANED`, `REF_DIVERGED`, `FILTER_CHANGED`) or before running `git syspec propose` (including `--new --push --create-pr`).
   - After spec PRs are merged, run `git syspec sync --prune` to advance `resolvedCommit` and remove merged local proposal artifacts.
3. **Task Closure:**
   - Commit code changes first (`<commit-sha>`) and verify `git commit` was not blocked or altered by local hooks (`HOOK_INTERRUPTED` / `COMMIT_FAILED`).
   - Run `git syspec mark --spec <specPath> --commit <commit-sha> --files-mode merge --stage --json`.
   - If `configDirty: true`, commit `.syspec.json` separately (`chore(syspec): ...`). Never run untracked `git commit --amend` on a marked commit.
<!-- syspec:end -->
