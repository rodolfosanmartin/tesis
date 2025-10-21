# Proyecto de Tesis - Machine Learning

Proyecto de investigación en Machine Learning con un entorno completo y organizado para desarrollo, experimentación y análisis de modelos.

## Características

- Entorno Python 3.11 con más de 50 paquetes de ML/DL
- Estructura de proyecto profesional y escalable
- Notebooks de ejemplo para comenzar rápidamente
- Configuración automatizada con Makefile
- Control de versiones con Git

## Estructura del Proyecto

```
TESIS/
├── config/           # Configuraciones
├── data/            # Datos (raw, processed, external)
├── docs/            # Documentación
├── models/          # Modelos entrenados
├── notebooks/       # Jupyter notebooks
├── src/             # Código fuente
└── tests/           # Tests
```

Ver [ESTRUCTURA.md](docs/ESTRUCTURA.md) para más detalles.

## Instalación Rápida

```bash
# Con Conda (recomendado)
conda env create -f environment.yml
conda activate ml-env

# Con pip
python -m venv venv
source venv/bin/activate  # Windows: venv\Scripts\activate
pip install -r requirements.txt
```

Ver [GUIA_INICIO.md](docs/GUIA_INICIO.md) para instrucciones detalladas.

## Requisitos previos

- Python 3.11 (recomendado). Comprueba tu versión con:

  ```bash
  python --version
  ```

- Opcional: [Miniconda](https://docs.conda.io/en/latest/miniconda.html) o [Anaconda](https://www.anaconda.com/).

## Instalación con pip

1. Crea y activa un entorno virtual (ejemplos):

   ```bash
   python -m venv .venv
   source .venv/bin/activate  # En Windows usa: .venv\Scripts\activate
   ```

2. Instala los paquetes:

   ```bash
   pip install --upgrade pip
   pip install -r requirements.txt
   ```

## Instalación con Conda

1. Crea el ambiente definido en `environment.yml`:

   ```bash
   conda env create -f environment.yml
   ```

2. Activa el ambiente:

   ```bash
   conda activate ml-env
   ```

## Notas sobre frameworks pesados

- `tensorflow`, `torch`, `torchvision` y `torchaudio` se instalan en sus variantes CPU. Si necesitas soporte GPU, sigue las instrucciones oficiales de cada proyecto y ajusta las versiones cuando corresponda.
- En macOS con procesadores Apple Silicon (`arm64`) puede que necesites ejecutar:

  ```bash
  pip install tensorflow-macos tensorflow-metal
  ```

  y eliminar la línea de `tensorflow` estándar del `requirements.txt`.

## Paquetes incluidos (resumen)

- **Stack científico**: `numpy`, `pandas`, `scipy`, `scikit-learn`.
- **Visualización y notebooks**: `matplotlib`, `seaborn`, `plotly`, `jupyterlab`.
- **Deep Learning**: `tensorflow`, `torch`, `torchvision`, `torchaudio`.
- **Gradient boosting**: `xgboost`, `lightgbm`, `catboost`.
- **NLP**: `transformers`, `datasets`, `spacy`, `nltk`, `sentencepiece`.
- **Visión por computadora**: `opencv-python`, `scikit-image`, `pillow`.
- **Optimización y seguimiento**: `optuna`, `mlflow`, `tensorboard`.
- **Interpretabilidad**: `shap`, `lime`.

Ajusta la lista según tus necesidades específicas o agrega librerías adicionales en el archivo `requirements.txt`.

## Comandos Útiles

```bash
make help       # Ver todos los comandos
make install    # Instalar dependencias
make jupyter    # Iniciar Jupyter Lab
make format     # Formatear código
make clean      # Limpiar archivos temporales
```

## Primeros Pasos

1. Instala las dependencias (ver arriba)
2. Abre `notebooks/01_exploracion_datos.ipynb` en Jupyter
3. Coloca tus datos en `data/raw/`
4. Empieza a experimentar

## Documentación

- [Guía de Inicio](docs/GUIA_INICIO.md) - Tutorial completo
- [Estructura del Proyecto](docs/ESTRUCTURA.md) - Organización detallada

## Autor

Rodolfo San Martin

## Licencia

Este proyecto es para uso académico (Tesis).
