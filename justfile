set windows-shell := ["powershell.exe", "-NoLogo", "-Command"]

default:
    @just --list --unsorted

# Run tests with every extension installed
test *params:
    uv run --locked --all-extras pytest --durations=10 --durations-min=1 {{ params }}

# Report branch coverage and write coverage.xml
test-cov *params:
    uv run --locked --all-extras pytest --cov --cov-report=term-missing --cov-report=xml {{ params }}

ruff-check *params:
    uv run --locked ruff check {{ params }}

ruff-format *params:
    uv run --locked ruff format {{ params }}

typos:
    uv run --locked prek run --all-files codespell typos

lint: ruff-check ruff-format typos

mypy *params:
    uv run --locked mypy {{ params }}

zizmor:
    uv run --locked zizmor --offline .github/workflows

pre-commit-install:
    uv run --locked prek install

pre-commit:
    uv run --locked prek run

pre-commit-all:
    uv run --locked prek run --all-files
