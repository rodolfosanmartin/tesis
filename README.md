# Entorno de Machine Learning en Python

Este proyecto incluye un conjunto curado de paquetes para trabajar con modelos de machine learning clásicos y de deep learning en Python. El repositorio está listo para crear un entorno virtual con `pip` o un ambiente de Conda basado en el archivo `environment.yml`.

## Estructura

- `requirements.txt`: lista de paquetes con versiones fijas para instalar vía `pip`.
- `environment.yml`: definición de un ambiente Conda (`ml-env`) con todas las dependencias.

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

## Próximos pasos sugeridos

- Ejecutar notebooks de prueba o scripts existentes en tu proyecto.
- Configurar un repositorio de control de versiones (`git init`) para registrar cambios.
- Añadir scripts de automatización (por ejemplo, `Makefile` o `.env`) si tus workflows lo requieren.
