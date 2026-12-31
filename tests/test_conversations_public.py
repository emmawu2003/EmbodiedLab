"""Public tests for conversation create / read / delete.

Note: 'client' is a fixture function that provides a Flask test server
interface with a clean database.  It is implemented in conftest.py and reused
by many tests.  Docs: https://docs.pytest.org/en/latest/fixture.html
"""

import re
import urllib.parse


def _redirect_path(response):
    """Return the path portion of a 302 response's Location header."""
    return urllib.parse.urlsplit(response.headers["Location"]).path


def test_create_redirects_to_conversation(client):
    """Verify POST /conversations/ creates a conversation and redirects to it."""
    response = client.post("/conversations/")
    assert response.status_code == 302
    path = _redirect_path(response)
    # Matches /conversations/<uuid>/
    assert re.match(
        r"^/conversations/[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-"
        r"[0-9a-f]{4}-[0-9a-f]{12}/$",
        path,
    )

    # The new conversation page renders.
    response = client.get(path)
    assert response.status_code == 200
