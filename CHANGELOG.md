# Changelog

Notable changes per release, newest first. Versions follow [Semantic Versioning](https://semver.org/) and every
release is a git-flow tag (`git tag`). Releases before v1.0.0 are only recorded as tags and in `git log`.

## v1.0.1 — 2026-12-07

**AI Open Starter, part of the AI Open family.** The display name is now AI Open Starter, next to
[AI Open Platform](https://github.com/angelmtenor/ai-circus-framework), [AI Open Training](https://github.com/angelmtenor/ai-open-training)
and [AI Open Toolkit](https://github.com/angelmtenor/ai-circus). The repository and the `uvx cookiecutter` URL keep
their names, and a generated project is unchanged apart from two comments.

### Changed
- README: the family's tagline and a note on the name under the title; the suite table becomes the AI Open family,
  and the conventions section points at AI Open Platform v1.0.
- Documentation site, cookiecutter's default `project_description` and the generated `.pre-commit-config.yaml`
  header name AI Open Starter.

## v1.0.0 — 2026-12-07

**The first stable release.** The template carries AI Open Framework v1.0.0's conventions (the framework's services
are generated from it) and is now documented as part of a four-repo suite with
[AI Open Training](https://github.com/angelmtenor/ai-open-training), [ai-circus](https://github.com/angelmtenor/ai-circus)
and [AI Open Framework](https://github.com/angelmtenor/ai-circus-framework). From here on,
[Semantic Versioning](https://semver.org/) covers the `cookiecutter.json` prompts and the generated project's `make`
targets: a breaking change to either means a new major version.

### Changed
- **The suite:** the README presents the template next to
  [AI Open Training](https://github.com/angelmtenor/ai-open-training) (the course, whose module 01 generates a
  project from it), [ai-circus](https://github.com/angelmtenor/ai-circus) and
  [AI Open Framework](https://github.com/angelmtenor/ai-circus-framework), and lists how a generated project lines up
  with the framework's v1.0.0 conventions. `uvx cookiecutter` is now the documented way to run it.
- **Generated CI:** `actions/checkout` v7.0.1, `astral-sh/setup-uv` v10.4.2 and `anchore/sbom-action` v0.24.4,
  pinned by commit SHA (they were on v4, v4 and v0.24.0). Template CI also moves to setup-uv v10.4.2.
- **Generated README:** says Ubuntu 24.04 LTS or newer (26.04 LTS recommended), as the course and the framework do;
  the static version badge, which went stale on the first release, gives way to a link to `CHANGELOG.md`.
- **Generated `AGENTS.md`:** a release bumps `version` in `pyproject.toml` and adds its notes to `CHANGELOG.md`.

### Added
- **Generated projects:** a `filelock>=4.3.3` floor (`[tool.uv] constraint-dependencies`; `uv audit` fails below
  it, as it did in the framework's CI), Dependabot updates for the Docker base images, and a starter `CHANGELOG.md`.
- **Documentation website** at [angelmtenor.github.io/ai-circus-template](https://angelmtenor.github.io/ai-circus-template/):
  MkDocs Material built from the repository's own Markdown, published by `.github/workflows/docs.yml`.
- **Template repository tooling:** a `Makefile` (`make check` bakes a project and runs its own checks, as Template CI
  does; `make docs`, `make docs-build`), a root `pyproject.toml`/`uv.lock` for the docs tooling (Dependabot keeps it
  current), the MIT `LICENSE` and this changelog.
