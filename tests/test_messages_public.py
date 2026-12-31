"""Public tests for sending messages.

The default model is the staff echo server, which replies with the most recent
user message verbatim.

Note: 'client' is a fixture function that provides a Flask test server
interface with a clean database.  It is implemented in conftest.py and reused
by many tests.  Docs: https://docs.pytest.org/en/latest/fixture.html
"""

import urllib.parse


def _redirect_path(response):
    """Return the path portion of a 302 response's Location header."""
    return urllib.parse.urlsplit(response.headers["Location"]).path


def test_send_message_echo_reply(client):
    """Verify sending a message stores it and an echoed assistant reply."""
    path = _redirect_path(client.post("/conversations/"))

    response = client.post(
        f"{path}messages/",
        data={"content": "Hello world", "model": "echo-1"},
    )
    assert response.status_code == 302

    # The conversation page now shows the user message and the echoed reply.
    response = client.get(path)
    assert response.status_code == 200
    html = response.get_data(as_text=True)
    # "Hello world" appears at least twice: the user message and the echo.
    assert html.count("Hello world") >= 2
