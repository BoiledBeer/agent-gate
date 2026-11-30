#!/usr/bin/env bash
# Post-edit hook: auto-fix and format, exit 2 if violations remain.
cd "$(git rev-parse --show-toplevel)" || exit 1
if ! uv run ruff check --fix --quiet --output-format concise 1>&2; then
  uv run ruff format --quiet
  exit 2
fi
uv run ruff format --quiet
