"""Shared fixtures for demonstrating conftest.py.

https://docs.pytest.org/en/stable/how-to/fixtures.html#scope-sharing-fixtures-across-classes-modules-packages-or-session

"""

import pytest


@pytest.fixture
def example_fixture() -> str:
    """Return the expected string for hello()."""
    return "Hello, python-template!"
