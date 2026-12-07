# AI Open Starter

> **About the name.** Part of the AI Open family: Platform, Training, Toolkit and Starter.
> The family was first called AI Circus, a nod to Monty Python's Flying Circus, so the
> repository paths and the `ai-circus` package keep that name.

**Part of AI Open: open, governed AI, written for humans and agents.**

**A [cookiecutter](https://cookiecutter.readthedocs.io/) scaffold for Python projects that pass
`make check` from their first minute:** packaging, backend services, CLIs, libraries. It carries
the conventions of AI Open Platform v1.0, whose services are generated from it.

---

[![Latest release](https://img.shields.io/github/v/tag/angelmtenor/ai-circus-template?sort=semver&label=release&color=22C55E)](CHANGELOG.md)
[![Template CI](https://github.com/angelmtenor/ai-circus-template/actions/workflows/template-ci.yml/badge.svg?branch=main)](https://github.com/angelmtenor/ai-circus-template/actions/workflows/template-ci.yml)
![Python](https://img.shields.io/badge/python-3.14-3776AB?logo=python&logoColor=white)
[![License: MIT](https://img.shields.io/badge/license-MIT-22C55E)](LICENSE)

📖 **Documentation website:** [angelmtenor.github.io/ai-circus-template](https://angelmtenor.github.io/ai-circus-template/)

```bash
uvx cookiecutter https://github.com/angelmtenor/ai-circus-template
cd <your-project-slug> && make setup && make check
```

---

## Part of the AI Open family

Four open-source repositories, each with one job:

| Repository | Its job | Start here when… |
|---|---|---|
| 🎪 [AI Open Platform](https://github.com/angelmtenor/ai-circus-framework) ([website](https://angelmtenor.github.io/ai-circus-framework/)) | The running platform: multi-tenant ML, RAG and agents with governance, on Kubernetes; every backend service is a project generated from this template | you want the **same ideas at full scale** |
| 🎓 [AI Open Training](https://github.com/angelmtenor/ai-open-training) ([website](https://angelmtenor.github.io/ai-open-training/)) | The course: 18 modules in four levels, from your development environment to a capstone on Kubernetes (module 01 generates a project from this template) | you want to **learn** AI engineering step by step |
| 🧰 [AI Open Toolkit](https://github.com/angelmtenor/ai-circus) ([website](https://angelmtenor.github.io/ai-circus/)) | A small reference backend you can read in an afternoon (RAG retriever, two agent demos), and the tool landscape | you want a **compact example** of the conventions on GenAI code |
| 🧩 **AI Open Starter** (this repo) | The cookiecutter template: a new Python project that passes `make check` from its first minute | you want to **start** a project |

The generated project is general-purpose: no GenAI or LLM packages. Add them when your project
needs them; AI Open Toolkit and AI Open Platform show how.

---

## What you get

- **`core/`**: Loguru-based logging (`core/logger.py`), system and environment info
  (`core/info.py`), and a settings generator (`core/config_generator.py`) that turns a declarative
  `settings.yaml` into a validated `pydantic-settings` model (`data_model.py`) and a matching
  `.env.example`; `make qa` fails if they drift apart.
- **`tools/`**: two example CLI tools (`hello_world`, `check_service`) that show the pattern for
  new tools, and **`app.py`**, a minimal entry point wired to the config and the logger.
- **Development tooling:** `uv`, `ruff`, `pyrefly`, `pytest` with a coverage floor, `pre-commit`
  (with `gitleaks` and `checkmake`), a `Makefile`, and a VS Code Dev Container.
- **Security gates:** `make qa` fails on any known CVE (`uv audit`). GitHub Actions CI
  (least-privilege, SHA-pinned actions) mirrors `make check` and adds a full-history gitleaks
  scan, a Trivy image scan with an SBOM, and commitlint. Dependabot opens weekly grouped update PRs
  for `uv`, GitHub Actions and the Docker base images; `CODEOWNERS` requests review from the
  maintainer.
- **Dockerfile:** multi-stage, pinned `uv`, bytecode precompiled, root-owned code, a non-root
  runtime user (UID 1000), no `pip` in the final image.
- **git-flow ready:** the generated repo starts with `main` + `develop` and an initial commit;
  `AGENTS.md` documents the branching model and the release steps, and `CHANGELOG.md` is ready for
  the first release notes.
- **Repository files:** `LICENSE` (MIT, Apache-2.0 or Proprietary), `CONTRIBUTING.md`,
  `CODE_OF_CONDUCT.md`, `SECURITY.md`, a PR template, and the commit style guide (`styleguide.md`).
- **Instructions for coding agents:** `AGENTS.md` (security rules, human-in-the-loop protocol,
  verification requirements) and `SKILLS.md` (architecture and coding standards) are the source of
  truth; `CLAUDE.md`, `GEMINI.md` and `.github/copilot-instructions.md` point back to them, and
  `.copilotignore`/`.geminiignore` keep secrets out of agent context.

### In line with AI Open Platform v1.0

| Convention | In a generated project |
|---|---|
| Python | 3.14 (the `python_version` prompt) |
| Tooling | `uv`, `ruff>=0.16`, `pyrefly>=0.53`, `pytest` with a coverage floor |
| `make check` | `qa` (pre-commit: ruff, ruff-format, pyrefly, gitleaks, checkmake, file hygiene; `settings.yaml` drift check; `uv audit`) then `test` |
| CI | `check`, full-history `gitleaks`, `container-scan` (Trivy HIGH/CRITICAL + SPDX SBOM), `commitlint`; `contents: read` by default; every action pinned by commit SHA |
| Dependabot | Weekly, grouped minor/patch, `setup(deps)` commits: `uv`, GitHub Actions, Docker |
| Dockerfile | Multi-stage, `uv` pinned by version, uv cache mount, non-root `app` user |
| Dependency floors | `filelock>=4.3.3` (`uv audit` fails below it; it broke the Platform's CI). `oauthlib` is not in a generated project; if you add it, take 4.0.1 or newer |
| Agent rules | `AGENTS.md`, `SKILLS.md` and `CLAUDE.md` are the Platform services' own files |

---

## Prerequisites

Linux, **Ubuntu 24.04 LTS or newer (26.04 LTS recommended)**: native, in WSL on Windows, on a
remote VM, or in a VS Code Dev Container. macOS works too. The course's
[module 00](https://angelmtenor.github.io/ai-open-training/modules/00-environment.html) walks
through each option.

- [uv](https://docs.astral.sh/uv/getting-started/installation/) (it runs cookiecutter with `uvx`)
  and `git`.
- [Docker](https://docs.docker.com/engine/install/ubuntu/) for the generated project's image and
  Dev Container.
- On Windows: [WSL](https://learn.microsoft.com/en-us/windows/wsl/install), and VS Code on the host
  with the Remote - WSL extension.

## Usage

```bash
uvx cookiecutter https://github.com/angelmtenor/ai-circus-template
```

You'll be prompted for `project_name`, `author_name`, `author_email`, `license`, `python_version`,
etc. After generation, the post-generation hook will:

1. Run the settings generator (via `uv run`) to produce `data_model.py` and `.env.example` from
   `settings.yaml`.
2. Initialize a local git repository (`main` + `develop`, checked out on `develop`) with an
   initial commit.

Then, inside the generated project:

```bash
make setup
make check
make run
```

Later, `make all` runs a full end-to-end verification (clean, setup, check, run), useful to
confirm the whole project still works after changes.

## Customizing

- Add new env vars in `settings.yaml`, then run `make generate-data-model`.
- Set `CODEOWNERS`' handle to a real GitHub user or team if `github_username_or_org` was left as a
  placeholder (GitHub ignores handles that don't resolve).
- Add new CLI tools under `src/<package_name>/tools/`, and register them as `[project.scripts]`
  in `pyproject.toml`.
- Replace the `check_service` example with your own external API integration.

## Template variables

See [cookiecutter.json](cookiecutter.json) for the full list of prompts (project name, slug and
package name, description, author, license, Python version, etc.).

## Working on the template

| Command | What it does |
|---|---|
| `make check` | Bakes a project with the default answers and runs its `make install`, `make check` and `make run`, then checks the tree is still clean: what Template CI does on every push and weekly |
| `make bake` | Only bakes the project (into `~/.cache/ai-circus-template-bake/baked-app`) |
| `make docs` / `make docs-build` | Serve the documentation website locally / strict build, as CI does |

Releases follow [Semantic Versioning](https://semver.org/) and git-flow, and are listed in the
[CHANGELOG](CHANGELOG.md). Since v1.0.0 the public surface is the `cookiecutter.json` prompts and
the generated project's `make` targets.
