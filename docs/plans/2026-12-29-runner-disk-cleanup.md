# Plan: self-hosted runner disk cleanup
Status: Complete
Host: other · Planner: host · Providers: claude+codex
Allowed providers: claude+codex
## Goal / Done when / Non-goals
Goal: after each run on the self-hosted Linux runner, delete generated files older than 7 days.
Done when: both self-hosted jobs run the cleanup with `if: always()` and tests pass.
Non-goals: hosted-runner workflows, anything on the machine not produced by these jobs (except Docker dangling images/build cache).
## Contracts
`.github/scripts/cleanup_runner.sh`: never fails the job; removes dangling images and build cache older than 168h, `$GITHUB_WORKSPACE/output` files and runner `_diag/*.log` (`$RUNNER_WORKSPACE/../../_diag`) older than 7 days.
## Waves
| # | Task | Tier | Provider | Needs | Files owned | Depends on | Acceptance |
|---|------|------|----------|-------|-------------|------------|------------|
| 1.1 | Cleanup script + final step in self-hosted jobs + test | light (A0 B1 R0) → claude-haiku-5-5 | claude | none | .github/scripts/cleanup_runner.sh, .github/workflows/daily-kindle.yml, .github/workflows/managed-delivery.yml, tests/test_workflow.py | — | per Contracts; `if: always()`; pytest passes |
## Log
Baseline: dirty tree before wave 1; own snapshot at /tmp/own-cleanup.snap
Launch 1.1 light claude-haiku-5-5 (run id in launch notice)
1.1 done (d38a8d15), verify pass 445 tests (09db28e2). Mix: 1 light, no escalations.
