import os
import unittest
from unittest.mock import patch

from httpx import ASGITransport, AsyncClient, Request, Response
from openai import AuthenticationError

from app.main import app
from app.provider_check import check_provider


class FoundationTest(unittest.IsolatedAsyncioTestCase):
    async def test_health_is_independent_of_provider_credentials(self):
        transport = ASGITransport(app=app)
        async with AsyncClient(transport=transport, base_url="http://test") as client:
            response = await client.get("/health")
        self.assertEqual(response.status_code, 200)
        self.assertEqual(response.json(), {"status": "UP"})

    def test_provider_check_skips_without_credentials(self):
        with patch.dict(os.environ, {"OPENAI_API_KEY": ""}):
            diagnostic = check_provider()
        self.assertEqual(diagnostic.status, "skipped")
        self.assertEqual(diagnostic.error_code, "missing_api_key")

    def test_provider_check_reports_http_status_without_error_body(self):
        request = Request("GET", "https://api.openai.com/v1/models")
        response = Response(401, request=request)
        error = AuthenticationError("private response", response=response, body=None)
        with patch.dict(os.environ, {"OPENAI_API_KEY": "synthetic-test-key"}):
            with patch("app.provider_check.OpenAI") as client:
                sdk = client.return_value.__enter__.return_value
                sdk.models.with_raw_response.list.side_effect = error
                diagnostic = check_provider()
        self.assertEqual(diagnostic.status, "failed")
        self.assertEqual(diagnostic.http_status, 401)
        self.assertEqual(diagnostic.error_code, "provider_http_error")
        self.assertNotIn("private response", repr(diagnostic))
