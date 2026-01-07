# Frontend — Deploy Instructions

This frontend is a Vite React app that serves the static portfolio and embeds the Swagger UI at `/api/docs`.

Local dev

```bash
cd frontend
npm install
npm run dev
```

Build (static) — Cloudflare Pages

```bash
cd frontend
npm ci
npm run build
# output will be in frontend/dist
```

Cloudflare Pages

-   Create a Cloudflare Pages project and connect this repository.
-   Set the build command to `npm run build` and the publish directory to `frontend/dist`.
-   Alternatively you can add the following GitHub Actions secrets to enable the automated deploy workflow:
    -   `CLOUDFLARE_API_TOKEN`
    -   `CLOUDFLARE_ACCOUNT_ID`
    -   `CLOUDFLARE_PROJECT_NAME`

Cost: Cloudflare Pages is free for the static site. Swagger UI references `frontend/public/api/openapi.yaml`.
