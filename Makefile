PY=python
PIP=pip
UV=uv

.PHONY: setup run test lint fmt

setup:
	@command -v $(UV) >/dev/null 2>&1 && $(UV) pip install -r requirements.txt || $(PIP) install -r requirements.txt
	@test -f .env || cp .env.example .env || true

run:
	$(PY) main.py

test:
	$(PY) -m pytest -q

lint:
	$(PY) -m ruff check .

fmt:
	$(PY) -m ruff check --fix .
	$(PY) -m black .
