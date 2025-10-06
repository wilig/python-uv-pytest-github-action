# Python Pytest GitHub Action (UV)
Github Action for Pytest with Python Slim Docker image using uv (supports install of numpy and pandas and takes very less time to build)

Run any Pytest command using the action -

```bash
$ uv run pytest test/unit
```

### Usage

```yml
- name: Python Pytest GitHub Action (UV)
  uses: wilig/python-uv-pytest-github-action
  with:
    args: uv sync && uv run pytest
```

### Benefits of UV

- **Fast**: uv is 10-100x faster than pip and poetry
- **Modern**: Uses the latest Python package management standards
- **Efficient**: Better dependency resolution and caching
- **Compatible**: Works with standard pyproject.toml files
