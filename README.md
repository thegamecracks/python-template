# python-template

This template encompasses my recommended tooling for building modern Python
projects.

## Features

- Project management with [uv](https://docs.astral.sh/uv/)
- Strict linting with [Ruff](https://docs.astral.sh/ruff/)
- Typechecking with [ty](https://docs.astral.sh/ty/)
- pre-commit hooks using [Prek](https://prek.j178.dev/)
- Markdown formatting with [Rumdl](https://rumdl.dev/)
- Link checking with [Lychee](https://lychee.cli.rs/)

## Opinionated configuration

### exclude-newer

https://docs.astral.sh/uv/reference/settings/#exclude-newer

The `[tool.uv]` table in pyproject.toml has `exclude-newer = "7 days"` set.
This is to help protect you from
[supply chain attacks](https://astral.sh/blog/securing-from-supply-chain-attacks).
If you need newer releases of your dependencies, consider exempting specific
dependencies like so:

```toml
[tool.uv]
exclude-newer = "7 days"
exclude-newer-package = {
    tqdm = "1 day",     # lower cooldown to a date/duration
    markupsafe = false, # ignore cooldown for this package
}
```

## Creating from scratch

uv already has a [great guide](https://docs.astral.sh/uv/guides/projects/) on
how to use their own CLI to create and manage your projects. Shocker! However,
I'll give you the first starting point on initializing your project, if you
don't want to blindly start a repository from this template:

1. Is it a tool you want to publish so others can install with
   [pipx](https://pipx.pypa.io/stable/tutorial/getting-started.html) or
   [uv tool](https://docs.astral.sh/uv/guides/tools/)? `uv init --app`
2. Is it a library you want to publish so others can import it? `uv init --lib`
3. Is it an application where you only care about running inside the repository?
   `uv init --no-package`

If you're not used to Python's
[packaging ecosystem](https://packaging.python.org/en/latest/), (3) will feel
most familiar as it gives you a traditional `main.py` script you can run with
`uv run main.py`. However, it omits the `[build-system]` table from your 
pyproject.toml which means you will not be able to publish your project in
a conventional manner for others to install. This is fine for internal apps
where you aren't planning to publish it, but if you're comfortable working
with Python packages, you can always choose (1) regardless of what app it is.

## Best practices for security

- https://astral.sh/blog/securing-from-supply-chain-attacks
