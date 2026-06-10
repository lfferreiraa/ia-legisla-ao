.PHONY: help install format lint typecheck test check run-streamlit run-api run-cli docker-up docker-down clean pre-commit

help:
	@echo "🤖 Assistente de Legislação Brasileira"
	@echo ""
	@echo "Available commands:"
	@echo "  make install        - Install dependencies with Poetry"
	@echo "  make format         - Format code with Black"
	@echo "  make lint           - Lint code with Ruff"
	@echo "  make typecheck      - Type check with Mypy"
	@echo "  make test           - Run tests with coverage"
	@echo "  make check          - Run all code quality checks"
	@echo "  make run-streamlit  - Run Streamlit UI"
	@echo "  make run-api        - Run FastAPI server"
	@echo "  make run-cli        - Run CLI interface"
	@echo "  make docker-up      - Start Docker containers"
	@echo "  make docker-down    - Stop Docker containers"
	@echo "  make clean          - Clean up temporary files"
	@echo "  make pre-commit     - Set up pre-commit hooks"

install:
	poetry install

format:
	poetry run black app tests
	poetry run ruff check --fix app tests

lint:
	poetry run ruff check app tests
	poetry run black --check app tests

typecheck:
	poetry run mypy app --ignore-missing-imports

test:
	poetry run pytest tests/ --cov=app --cov-report=html --cov-report=term-missing

check: format lint typecheck test
	@echo "✅ All checks passed!"

run-streamlit:
	poetry run streamlit run app/ui/streamlit_app.py

run-api:
	poetry run uvicorn app.api:app --reload --host 0.0.0.0 --port 8000

run-cli:
	poetry run python -m app.main

docker-build:
	docker build -t legislacao-rag:latest .

docker-up:
	docker-compose up -d

docker-down:
	docker-compose down

docker-logs:
	docker-compose logs -f

clean:
	find . -type d -name __pycache__ -exec rm -rf {} + 2>/dev/null || true
	find . -type d -name .pytest_cache -exec rm -rf {} + 2>/dev/null || true
	find . -type d -name .mypy_cache -exec rm -rf {} + 2>/dev/null || true
	find . -type f -name "*.pyc" -delete
	rm -rf htmlcov/
	rm -rf .coverage
	rm -rf dist/
	rm -rf build/
	@echo "✅ Cleaned up!"

pre-commit:
	poetry run pre-commit install
	@echo "✅ Pre-commit hooks installed!"

requirements:
	poetry export -f requirements.txt --output requirements.txt --without-hashes

# Development workflow
dev: clean install pre-commit format lint
	@echo "✅ Development environment ready!"

# CI/CD simulation
ci: clean install lint typecheck test
	@echo "✅ CI checks passed!"
