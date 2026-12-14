# GitHub Copilot Instructions

<!-- syspec:start -->
## git-syspec Agent Adapter

Follow `AGENTS.md` as the single source of truth for repository rules and architecture.

- **Task Start:** Run `git syspec drift --json` (and `git syspec show`/`diff` for drifted or `UNKNOWN` specs). Respect specs in `BUILDING` status owned by another team member.
- **Anti-Loop Guards:** Check `openProposals` in `drift --json` before proposing updates; never silently mutate `pinnedRef` mid-task; ask for human confirmation on structural anomalies (`SPEC_REMOVED`, `COMMIT_ORPHANED`, `REF_DIVERGED`, `FILTER_CHANGED`) or before `git syspec propose`.
- **Task Closure:** Commit code first (`<commit-sha>`), run `git syspec mark --spec <specPath> --commit <commit-sha> --files-mode merge --stage --json`, then commit `.syspec.json` separately (`chore(syspec): ...`). Never `git commit --amend` a marked commit.
<!-- syspec:end -->
