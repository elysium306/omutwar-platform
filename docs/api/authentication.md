# Authentication

This API supports two authentication methods:

-   API Key: use the `x-api-key` header for service-to-service calls.
-   JWT Bearer: use `Authorization: Bearer <token>` for user-scoped requests.

Examples:

curl -H "x-api-key: $API_KEY" https://api.omutwar.com/health

For production, rotate keys regularly and store secrets in AWS Secrets Manager.

## Using the Swagger UI Authorize button

When you open the Swagger UI at `/api-docs/index.html` you can click the **Authorize** button and provide credentials:

-   For API Key: choose `ApiKeyAuth` and paste your API key; Swagger will send it as `x-api-key` header for Try-It requests.
-   For JWT: choose `BearerAuth` and paste `Bearer <token>`.

Notes:

-   If Swagger UI is hosted on a different origin than the API, ensure the API allows CORS from the UI origin (the demo API enables open CORS by default). For production, restrict allowed origins.
-   Authorize will store credentials in the browser session for the duration of the page.
