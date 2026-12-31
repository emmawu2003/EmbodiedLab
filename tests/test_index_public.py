"""Public tests for the home and conversation view pages.

Note: 'client' is a fixture function that provides a Flask test server
interface with a clean database.  It is implemented in conftest.py and reused
by many tests.  Docs: https://docs.pytest.org/en/latest/fixture.html
"""


def test_index_anonymous(client):
    """Verify the home page renders for an anonymous visitor."""
    response = client.get("/")
    assert response.status_code == 200
