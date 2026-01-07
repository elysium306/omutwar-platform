import yaml
from pathlib import Path


def test_openapi_contains_core_paths():
    """Basic contract test: OpenAPI spec must include core paths used by the platform."""
    repo_root = Path(__file__).resolve().parents[2]
    spec_path = repo_root / "services" / "api" / "openapi.yaml"
    assert spec_path.exists(), f"OpenAPI spec not found at {spec_path}"

    spec = yaml.safe_load(spec_path.read_text())
    paths = spec.get("paths", {}) or {}

    assert "/health" in paths, "Missing /health path in OpenAPI spec"
    assert "/etl/run" in paths, "Missing /etl/run path in OpenAPI spec"
