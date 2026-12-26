# Releasing to PyPI

Before the first release, create the GitHub `package` environment and restrict deployments to tags matching `v*`. Register a [pending PyPI Trusted Publisher](https://docs.pypi.org/trusted-publishers/creating-a-project-through-oidc/) for `ag2-extensions` with owner `ag2ai`, repository `ag2-extensions`, workflow `python-package.yml`, and environment `package`. No PyPI token is needed.

1. For subsequent releases, run `uv version <version>`, commit `pyproject.toml` and `uv.lock`, and merge after checks pass.
2. Publish a GitHub Release from that commit with the tag `v<version>` (for example, `v0.1.0`). The [python-package workflow](https://github.com/ag2ai/ag2-extensions/actions/workflows/python-package.yml) verifies the tag, builds and checks the wheel and source distribution, then uploads both to PyPI.

For a dry run, dispatch `python-package` on a branch. It saves the `distributions` artifact without publishing. A manual run on a matching tag **publishes to PyPI**.
