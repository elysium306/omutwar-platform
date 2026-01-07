import json
import yaml
import os
import pytest
from jsonschema import validate
from fastapi.testclient import TestClient

from services.api.main import app


HERE = os.path.abspath(os.path.join(os.path.dirname(__file__), ".."))
SPEC_PATH = os.path.join(HERE, "openapi.yaml")


def load_spec():
    with open(SPEC_PATH, "r") as f:
        return yaml.safe_load(f)


def schema_for(name, spec):
    return spec["components"]["schemas"][name]


client = TestClient(app)


def test_health_contract():
    spec = load_spec()
    schema = schema_for("HealthResponse", spec)
    r = client.get("/health")
    assert r.status_code == 200
    validate(instance=r.json(), schema=schema)


def test_etl_contract():
    spec = load_spec()
    schema = schema_for("ETLStatusResponse", spec)
    r = client.get("/etl/status")
    assert r.status_code == 200
    validate(instance=r.json(), schema=schema)


def test_qa_contract():
    spec = load_spec()
    schema = schema_for("QAResultsResponse", spec)
    r = client.get("/qa/results")
    assert r.status_code == 200
    validate(instance=r.json(), schema=schema)
