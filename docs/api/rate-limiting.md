# Rate Limiting

Recommended approach:

-   Per-API-key quotas (requests per minute).
-   Burst limits and 429 responses with `Retry-After` header.
-   Backoff strategy documented for clients.

Server returns `429 Too Many Requests` when limits exceeded.
