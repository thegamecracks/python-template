"""A set of functions to return greetings."""

__all__ = ("hello",)


def hello(name: str = "python-template") -> str:
    """Create a greeting message.

    :param name: The name to be greeted.
    :returns: The formatted greeting.
    """
    return _create_hello_greeting(name)


def _create_hello_greeting(name: str) -> str:
    # Internal functions don't need docstrings
    if not isinstance(name, str):
        raise TypeError(f"Expected name of type str, got {type(name).__name__}")  # noqa: TRY003

    return f"Hello, {name}!"
