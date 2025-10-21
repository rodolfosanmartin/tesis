# Estructura del Proyecto

```
TESIS/
├── config/                 # Archivos de configuración
│   └── config.yaml        # Configuración principal
│
├── data/                   # Datos del proyecto
│   ├── raw/               # Datos originales (inmutables)
│   ├── processed/         # Datos procesados
│   └── external/          # Datos externos
│
├── docs/                   # Documentación
│   └── ESTRUCTURA.md      # Este archivo
│
├── models/                 # Modelos entrenados
│
├── notebooks/              # Jupyter notebooks
│   ├── 01_exploracion_datos.ipynb
│   └── 02_modelado_basico.ipynb
│
├── src/                    # Código fuente
│   ├── __init__.py
│   ├── models/            # Modelos ML
│   ├── features/          # Feature engineering
│   ├── visualization/     # Visualizaciones
│   └── utils/             # Utilidades
│
├── tests/                  # Tests unitarios
│
├── .editorconfig          # Configuración del editor
├── .gitignore             # Archivos ignorados por git
├── environment.yml        # Entorno Conda
├── Makefile              # Comandos útiles
├── README.md             # Documentación principal
├── requirements.txt      # Dependencias pip
└── setup.py              # Instalación del paquete

```

## Flujo de Trabajo Recomendado

1. **Datos**: Coloca datos crudos en `data/raw/`
2. **Exploración**: Usa notebooks en `notebooks/`
3. **Procesamiento**: Guarda datos limpios en `data/processed/`
4. **Código**: Exporta funciones reutilizables a `src/`
5. **Modelos**: Guarda modelos entrenados en `models/`
6. **Documentación**: Actualiza la documentación en `docs/`

## Convenciones

- Usa Python 3.11+
- Sigue PEP 8 para estilo de código
- Documenta funciones con docstrings
- Escribe tests para código crítico
