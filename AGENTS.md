# AGENTS.md

## Python tooling

- Ruff: <https://docs.astral.sh/ruff/llms.txt>
- ty: <https://docs.astral.sh/ty/llms.txt>
- uv: <https://docs.astral.sh/uv/llms.txt>

## Code quality tooling

- Rumdl: <https://rumdl.dev/global-settings/>
- Lychee: <https://lychee.cli.rs/guides/config/>
- Prek: <https://prek.j178.dev/llms.txt>

## Workflow

When finishing any change, run pre-commit hooks with `prek run -q --all-files`.
When finishing a Python change, also run `uv run pytest -q --tb=short`.
