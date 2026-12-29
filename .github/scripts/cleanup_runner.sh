#!/usr/bin/env bash
# Post-run housekeeping for the self-hosted Linux runner. Never fails the job:
# no `set -e`, and every command's failure is ignored.

# Docker: drop unused images and build cache older than 7 days (keeps tagged images in use).
docker image prune --force --filter until=168h
docker builder prune --force --filter until=168h

# Generated editions older than 7 days.
if [ -n "${GITHUB_WORKSPACE:-}" ] && [ -d "$GITHUB_WORKSPACE/output" ]; then
  find "$GITHUB_WORKSPACE/output" -type f -mtime +7 -delete
fi

# Runner diagnostic logs older than 7 days.
if [ -n "${RUNNER_WORKSPACE:-}" ] && [ -d "$RUNNER_WORKSPACE/../../_diag" ]; then
  find "$RUNNER_WORKSPACE/../../_diag" -name '*.log' -mtime +7 -delete
fi

exit 0
