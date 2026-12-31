"""Public tests for account create / login / logout and the session merge.

Note: 'client' is a fixture function that provides a Flask test server
interface with a clean database.  It is implemented in conftest.py and reused
by many tests.  Docs: https://docs.pytest.org/en/latest/fixture.html
"""

import urllib.parse

import bs4


def _redirect_path(response):
    """Return the path portion of a 302 response's Location header."""
    return urllib.parse.urlsplit(response.headers["Location"]).path


def test_login_logout_round_trip(client):
    """Verify a user can log in and log out."""
    response = client.post(
        "/accounts/login/",
        data={"email": "awdeorio@umich.edu", "password": "chickens"},
    )
    assert response.status_code == 302

    # Logged in: the home page shows the user's name.
    response = client.get("/")
    assert response.status_code == 200
    soup = bs4.BeautifulSoup(response.get_data(as_text=True), "html.parser")
    link = soup.select_one('a[href="/accounts/edit/"]')
    assert link.get_text(strip=True) == "Andrew DeOrio"

    # Log out.
    response = client.post("/accounts/logout/")
    assert response.status_code == 302

    # Logged out: the seed conversations are no longer visible.
    response = client.get("/")
    assert response.status_code == 200
    assert "Hello World" not in response.get_data(as_text=True)
