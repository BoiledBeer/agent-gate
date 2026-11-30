#!/usr/bin/env bash
cd "$(git rev-parse --show-toplevel)" || exit 1
if ! uv run ruff check --fix --quiet --output-format concise 1>&2; then
  uv run ruff format --quiet
  exit 2
fi
uv run ruff format --quiet
