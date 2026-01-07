from fastapi import FastAPI, Query, Body, HTTPException
from fastapi.responses import FileResponse, JSONResponse
from fastapi.middleware.cors import CORSMiddleware
from datetime import datetime, timezone

app = FastAPI(title="Omutwar Platform API")

# Allow Swagger UI (hosted separately) to call API during demos. For production, tighten origins.
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["GET", "POST", "PUT", "DELETE", "OPTIONS"],
    allow_headers=["*"],
)


@app.get("/health")
def health():
    """Health endpoint returning status and uptime."""
    uptime_seconds = 12345.67
    return JSONResponse(status_code=200, content={"status": "ok", "uptime_seconds": uptime_seconds})


@app.get("/etl/status")
def etl_status(pipeline: str | None = Query(None, description="Optional pipeline name")):
    """Return a sample ETL status for the named (or default) pipeline."""
    now = datetime.now(timezone.utc).isoformat()
    payload = {"pipeline": pipeline or "daily-ingest", "status": "succeeded", "last_run": now}
    return JSONResponse(status_code=200, content=payload)


@app.get("/qa/results")
def qa_results():
    """Return a sample QA results summary."""
    now = datetime.now(timezone.utc).isoformat()
    payload = {"tests_run": 120, "failures": 0, "last_run": now}
    return JSONResponse(status_code=200, content=payload)


@app.post("/etl/run", status_code=202)
def etl_run(body: dict = Body(...)):
    """Trigger an ETL run for a given pipeline. Returns 202 Accepted with run id."""
    pipeline = body.get("pipeline") or "daily-ingest"
    if not isinstance(pipeline, str):
        raise HTTPException(status_code=400, detail="pipeline must be a string")
    # Placeholder: enqueue run in real system
    run_id = "run-" + datetime.now(timezone.utc).strftime("%Y%m%d%H%M%S")
    return JSONResponse(status_code=202, content={"pipeline": pipeline, "run_id": run_id})


@app.get("/api/openapi.yaml")
def openapi_yaml():
    """Serve the OpenAPI YAML file so the Swagger UI can load it."""
    return FileResponse("openapi.yaml", media_type="text/yaml")


if __name__ == "__main__":
    import uvicorn

    uvicorn.run("main:app", host="0.0.0.0", port=8000, reload=True)
