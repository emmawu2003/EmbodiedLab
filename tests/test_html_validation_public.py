"""Public test: validate rendered HTML with the Nu Html Checker (vnu).

Renders each page the app serves and runs it through ``html5validator``, which
bundles the Nu Html Checker (``vnu``).  It is a declared dependency in
requirements.txt, so the test runs both locally and in the autograder.  Running
the checker requires a Java runtime.

Note: 'client' is a fixture function that provides a Flask test server
interface with a clean database.  It is implemented in conftest.py and reused
by many tests.  Docs: https://docs.pytest.org/en/latest/fixture.html
"""

import shutil
import subprocess
import urllib.parse


def _redirect_path(response):
    """Return the path portion of a 302 response's Location header."""
    return urllib.parse.urlsplit(response.headers["Location"]).path


def _page(response):
    """Assert a rendered page returned 200 and return its HTML.

    A non-200 response (for example a 404 or 500 error page) is still valid
    HTML5, so without this check the validator would pass silently on the
    wrong page.
    """
    assert response.status_code == 200, f"expected 200, got {response.status_code}"
    return response.get_data(as_text=True)


def _render_pages(client):
    """Return {name: html} for every page kind the app serves."""
    pages = {
        "home_anonymous": _page(client.get("/")),
        "login": _page(client.get("/accounts/login/")),
        "signup": _page(client.get("/accounts/create/")),
    }

    # Create an account (auto-login) to render the logged-in and edit pages
    # without depending on seed data.
    response = client.post(
        "/accounts/create/",
        data={
            "fullname": "New User",
            "email": "newuser@umich.edu",
            "password": "password123",
        },
    )
    assert response.status_code == 302
    pages["home_logged_in"] = _page(client.get("/"))
    pages["edit"] = _page(client.get("/accounts/edit/"))

    # Create a conversation and send a message so the conversation page has
    # content (a user message and the echoed assistant reply).
    path = _redirect_path(client.post("/conversations/"))
    client.post(f"{path}messages/", data={"content": "Hello world", "model": "echo-1"})
    pages["conversation"] = _page(client.get(path))
    return pages


def test_html_valid(client, tmp_path):
    """Verify every rendered page is valid HTML5.

    html5validator is a declared dependency in requirements.txt, so a missing
    validator means a broken environment and fails rather than skips.
    "--ignore JAVA_TOOL_OPTIONS" drops a spurious diagnostic some JREs emit,
    which would otherwise be read as a validation message.
    """
    for name, html in _render_pages(client).items():
        (tmp_path / f"{name}.html").write_text(html, encoding="utf-8")

    assert shutil.which("html5validator"), (
        "html5validator not found.  It is in requirements.txt; "
        "run bin/chat485install, and ensure a Java runtime is available."
    )
    result = subprocess.run(
        ["html5validator", "--root", str(tmp_path), "--ignore", "JAVA_TOOL_OPTIONS"],
        capture_output=True,
        text=True,
        check=False,
    )
    assert result.returncode == 0, (
        f"HTML validation failed:\n{result.stdout + result.stderr}"
    )
