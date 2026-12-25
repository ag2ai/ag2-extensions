# ag2-extensions

Extensions for the [AG2 agent framework](https://github.com/ag2ai/ag2), originally extracted from [AG2 1.4.4](https://github.com/ag2ai/ag2/tree/958b34a92bead1d361d16d9c45ff41b5db75ad82/ag2/extensions).

## Installation

From the repository root, install the package with Python 3.11 or newer:

```sh
python -m pip install .
```

`compaction_verifier` and `tealtiger` need only AG2. For `boxd`, `e2b`, `mi4afa`, `monty`, or `tenki`, install the matching extra. For example:

```sh
python -m pip install '.[monty]'
```

Import extensions from `ag2_extensions` instead of `ag2.extensions`:

```python
from ag2.tools import SandboxCodeTool
from ag2_extensions.monty import MontyEnvironment

tool = SandboxCodeTool(MontyEnvironment())
```

Monty starts a fresh Python session for each call by default. To share Python state across successful calls in one agent turn, use `MontyEnvironment(scope="turn")`. This requires [AG2 turn state support](https://github.com/ag2ai/ag2/pull/3884), which is not available in AG2 1.4.4.

## Development

Use [uv](https://docs.astral.sh/uv/) and [just](https://just.systems/) from the repository root:

```sh
uv sync --locked          # Development tools and SDKs, without PyTorch
just lint                 # Ruff fixes, formatting, license headers and spelling
just mypy                 # Type-check the package and tests
just test                 # Install all extras and run pytest
just test-cov             # Include branch coverage and write coverage.xml
just pre-commit-all       # Run all prek hooks on tracked files
just pre-commit-install   # Optional: install the Git hooks locally
```

To run a single extension's tests without installing the other SDKs:

```sh
uv run --locked --no-default-groups --group test --extra monty pytest tests/monty
```

## Releasing to PyPI

Before the first release, create the GitHub `package` environment and restrict deployments to tags matching `v*`. Register a [pending PyPI Trusted Publisher](https://docs.pypi.org/trusted-publishers/creating-a-project-through-oidc/) for `ag2-extensions` with owner `ag2ai`, repository `ag2-extensions`, workflow `python-package.yml`, and environment `package`. No PyPI token is needed.

1. For subsequent releases, run `uv version <version>`, commit `pyproject.toml` and `uv.lock`, and merge after checks pass.
2. Publish a GitHub Release from that commit with the tag `v<version>` (for example, `v0.1.0`). The `python-package` workflow verifies the tag, builds and checks the wheel and source distribution, then uploads both to PyPI.

For a dry run, dispatch `python-package` on a branch. It saves the `distributions` artifact without publishing. A manual run on a matching tag **publishes to PyPI**.
