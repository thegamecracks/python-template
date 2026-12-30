# Show available recipes.
_default:
    @just --list

# Cut a new release with an explicit version or major/minor/patch bump.
release version:
    #!/usr/bin/env bash
    set -euo pipefail
    version="{{version}}"

    if [[ -n "$(git status --porcelain)" ]]; then
        echo "error: working tree must be clean before cutting a release" >&2
        exit 1
    fi

    case "$version" in
        major|minor|patch)
            next_version="$(uv version --bump "$version" --dry-run --short)"
            version_args=(--bump "$version")
            ;;
        *)
            next_version="$(uv version "$version" --dry-run --short)"
            version_args=("$version")
            ;;
    esac

    tag="v$next_version"
    if git rev-parse --verify --quiet "refs/tags/$tag" >/dev/null; then
        echo "error: tag $tag already exists" >&2
        exit 1
    fi

    uv version "${version_args[@]}"
    python3 - "$next_version" <<'PY'
    import re
    import sys
    from datetime import datetime, timezone
    from pathlib import Path

    version = sys.argv[1]
    path = Path("CHANGELOG.md")
    text = path.read_text()

    unreleased_heading = "## [Unreleased]\n"
    if unreleased_heading not in text:
        raise SystemExit("error: CHANGELOG.md has no [Unreleased] section")
    if f"## [{version}]" in text:
        raise SystemExit(f"error: CHANGELOG.md already has an entry for {version}")

    release_date = datetime.now(timezone.utc).date().isoformat()
    release_heading = f"## [{version}] - {release_date}\n"
    text = text.replace(unreleased_heading, f"{unreleased_heading}\n{release_heading}", 1)

    match = re.search(
        r"^\[Unreleased\]: ([^ \n]+)/compare/([^\n]+?)\.\.\.HEAD$",
        text,
        re.MULTILINE,
    )
    if match is None:
        raise SystemExit("error: CHANGELOG.md has no [Unreleased] comparison link")

    base, previous = match.group(1), match.group(2)
    links = (
        f"[Unreleased]: {base}/compare/v{version}...HEAD\n"
        f"[{version}]: {base}/compare/{previous}...v{version}"
    )
    text = text[: match.start()] + links + text[match.end() :]
    path.write_text(text)
    PY

    git add pyproject.toml uv.lock CHANGELOG.md
    git commit -m "build: bump version to $next_version"
    git tag "$tag"

    printf '\nRelease %s is committed and tagged. Push it with:\n\n' "$tag"
    printf '  git push\n  git push --tags\n'
