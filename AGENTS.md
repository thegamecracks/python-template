# AGENTS.md

## Tooling references

When configuring or troubleshooting Python tooling, read the
[Ruff](https://docs.astral.sh/ruff/llms.txt),
[ty](https://docs.astral.sh/ty/llms.txt), or
[uv](https://docs.astral.sh/uv/llms.txt) docs. When configuring or
troubleshooting Markdown, link, or hook tooling, read the
[rumdl](https://rumdl.dev/global-settings/),
[lychee](https://lychee.cli.rs/guides/config/), or
[prek](https://prek.j178.dev/llms.txt) docs.

## Workflow

When making user-visible changes, add an entry under `[Unreleased]` in
`CHANGELOG.md`.

When finishing a Python change, run `uv run pytest -q --tb=short`. The installed
pre-commit hooks already run during commit, so there is no need to run `prek`
separately before committing. If hooks modify files during the commit, stage
those changes and retry the commit.
