#!/bin/sh
# The repository's one merge gate: lint, format, types, dead code, dependency audit, unit tests.
set -eu
cd "$(dirname "$0")/.."
uv run --locked ruff check .
uv run --locked ruff format --check .
uv run --locked mypy
uv run --locked vulture
uv run --locked pip-audit
uv run --locked python -m unittest discover -s tests -t .
