.PHONY: help install install-dev test lint format clean jupyter

help:
	@echo "Comandos disponibles:"
	@echo "  make install      - Instalar dependencias"
	@echo "  make install-dev  - Instalar dependencias de desarrollo"
	@echo "  make jupyter      - Iniciar Jupyter Lab"
	@echo "  make test         - Ejecutar tests"
	@echo "  make lint         - Revisar código con flake8"
	@echo "  make format       - Formatear código con black"
	@echo "  make clean        - Limpiar archivos temporales"

install:
	pip install -r requirements.txt

install-dev:
	pip install -r requirements.txt
	pip install pytest black flake8 isort

jupyter:
	jupyter lab

test:
	pytest tests/

lint:
	flake8 src/ tests/

format:
	black src/ tests/
	isort src/ tests/

clean:
	find . -type d -name "__pycache__" -exec rm -rf {} +
	find . -type f -name "*.pyc" -delete
	find . -type d -name ".pytest_cache" -exec rm -rf {} +
	find . -type d -name ".ipynb_checkpoints" -exec rm -rf {} +
