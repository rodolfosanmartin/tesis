# Proyecto de Tesis - Machine Learning

Proyecto de investigación en Machine Learning con un entorno completo y organizado para desarrollo, experimentación y análisis de modelos. Este repositorio proporciona una base sólida y profesional para proyectos de ciencia de datos, investigación académica, y desarrollo de modelos de machine learning.

## Tabla de Contenidos

- [Características Principales](#características-principales)
- [Estructura del Proyecto](#estructura-del-proyecto)
- [Requisitos del Sistema](#requisitos-del-sistema)
- [Instalación](#instalación)
- [Paquetes Incluidos](#paquetes-incluidos)
- [Guía de Uso](#guía-de-uso)
- [Flujo de Trabajo Recomendado](#flujo-de-trabajo-recomendado)
- [Comandos Útiles](#comandos-útiles)
- [Configuración del Entorno](#configuración-del-entorno)
- [Documentación Adicional](#documentación-adicional)
- [Solución de Problemas](#solución-de-problemas)
- [Contribuciones](#contribuciones)
- [Licencia](#licencia)

## Características Principales

Este proyecto está diseñado para proporcionar un entorno de trabajo completo y listo para usar en proyectos de Machine Learning:

- **Entorno Python 3.11** con más de 50 paquetes cuidadosamente seleccionados para ML/DL
- **Estructura de proyecto profesional** siguiendo las mejores prácticas de la industria
- **Notebooks de ejemplo** con plantillas para análisis exploratorio y modelado
- **Gestión de dependencias** con pip y Conda para máxima compatibilidad
- **Configuración automatizada** mediante Makefile para tareas comunes
- **Control de versiones** configurado con .gitignore optimizado para proyectos de ML
- **Documentación exhaustiva** para facilitar la incorporación de nuevos colaboradores
- **Modularidad** con código organizado en paquetes reutilizables

## Estructura del Proyecto

La estructura del proyecto sigue las convenciones estándar de la industria para proyectos de ciencia de datos:

```
TESIS/
├── config/                          # Archivos de configuración
│   └── config.yaml                 # Configuración principal del proyecto
│
├── data/                           # Directorio de datos (no versionado)
│   ├── raw/                       # Datos originales, inmutables
│   ├── processed/                 # Datos limpios y procesados
│   ├── external/                  # Datos de fuentes externas
│   └── README.md                  # Documentación sobre los datos
│
├── docs/                           # Documentación del proyecto
│   ├── ESTRUCTURA.md              # Descripción detallada de la estructura
│   └── GUIA_INICIO.md             # Guía de inicio rápido
│
├── models/                         # Modelos entrenados y serializados
│   └── README.md                  # Información sobre modelos guardados
│
├── notebooks/                      # Jupyter notebooks
│   ├── 01_exploracion_datos.ipynb # Análisis exploratorio de datos
│   ├── 02_modelado_basico.ipynb   # Entrenamiento y evaluación de modelos
│   └── README.md                  # Convenciones para notebooks
│
├── src/                            # Código fuente del proyecto
│   ├── __init__.py                # Inicialización del paquete
│   ├── models/                    # Scripts para modelos ML
│   │   └── __init__.py
│   ├── features/                  # Ingeniería de características
│   │   └── __init__.py
│   ├── visualization/             # Scripts para visualizaciones
│   │   └── __init__.py
│   └── utils/                     # Funciones auxiliares
│       └── __init__.py
│
├── tests/                          # Tests unitarios y de integración
│
├── .editorconfig                   # Configuración del editor
├── .gitignore                      # Archivos ignorados por git
├── environment.yml                 # Definición del entorno Conda
├── Makefile                        # Comandos automatizados
├── README.md                       # Este archivo
├── requirements.txt                # Dependencias Python (pip)
└── setup.py                        # Configuración de instalación del paquete
```

### Descripción de Directorios Principales

#### `config/`
Contiene archivos de configuración centralizados. El archivo `config.yaml` define parámetros del proyecto como rutas, hiperparámetros, y configuraciones de experimentos. Esto facilita cambiar configuraciones sin modificar el código.

#### `data/`
Almacena todos los datos del proyecto en tres categorías:
- **raw/**: Datos originales, nunca modificados (fuente de verdad)
- **processed/**: Datos limpios listos para modelado
- **external/**: Datos de APIs, web scraping, etc.

**Nota importante**: Los archivos de datos están excluidos del control de versiones por el `.gitignore`.

#### `notebooks/`
Jupyter notebooks para análisis exploratorio y experimentación. Usa una convención de nomenclatura numerada (01_, 02_, etc.) para mantener el orden del flujo de trabajo.

#### `src/`
Código fuente Python organizado en módulos:
- **models/**: Definiciones de modelos y lógica de entrenamiento
- **features/**: Transformaciones y generación de características
- **visualization/**: Funciones de visualización reutilizables
- **utils/**: Utilidades generales (logging, I/O, etc.)

#### `models/`
Almacena modelos entrenados (.pkl, .h5, .pt, etc.). También excluido del control de versiones. Para versionado de modelos considera usar MLflow o DVC.

Ver [ESTRUCTURA.md](docs/ESTRUCTURA.md) para más detalles.

## Requisitos del Sistema

Antes de comenzar, asegúrate de tener instalado lo siguiente:

### Requisitos Obligatorios

- **Python 3.11 o superior** (recomendado 3.11 para máxima compatibilidad)
  ```bash
  python --version  # Verifica tu versión
  ```

  Si no tienes Python 3.11, descárgalo desde [python.org](https://www.python.org/downloads/)

- **Git** para control de versiones
  ```bash
  git --version  # Verifica tu versión
  ```

### Requisitos Opcionales (pero Recomendados)

- **Conda/Miniconda** - Gestor de entornos y paquetes más robusto que pip
  - [Miniconda](https://docs.conda.io/en/latest/miniconda.html) (versión ligera, recomendada)
  - [Anaconda](https://www.anaconda.com/) (incluye muchos paquetes preinstalados)

- **Make** - Para usar el Makefile (viene preinstalado en Linux/macOS)

### Requisitos de Hardware

- **Espacio en disco**: ~5GB para el entorno completo con todas las dependencias
- **RAM**: Mínimo 8GB (recomendado 16GB para trabajar con datasets grandes)
- **CPU/GPU**:
  - Por defecto, las librerías de deep learning están configuradas para CPU
  - Para entrenar modelos grandes, se recomienda GPU con soporte CUDA

## Instalación

Hay dos formas principales de instalar el entorno: **usando Conda (recomendado)** o **usando pip**.

### Opción 1: Instalación con Conda (Recomendado)

Conda ofrece mejor gestión de dependencias y aislamiento del entorno. Es especialmente útil para paquetes con dependencias complejas de sistema.

#### Paso 1: Clonar el Repositorio

```bash
git clone https://github.com/rodolfosanmartin/tesis.git
cd tesis
```

#### Paso 2: Crear el Entorno Conda

```bash
conda env create -f environment.yml
```

Este comando:
- Crea un entorno virtual llamado `ml-env`
- Instala Python 3.11
- Instala todas las dependencias especificadas
- Puede tardar 10-15 minutos dependiendo de tu conexión

#### Paso 3: Activar el Entorno

```bash
conda activate ml-env
```

Deberías ver `(ml-env)` al inicio de tu línea de comandos.

#### Paso 4: Instalar el Proyecto en Modo Desarrollo

```bash
pip install -e .
```

Esto instala el proyecto como un paquete Python editable, permitiéndote importar módulos desde `src/` en cualquier lugar.

#### Verificar la Instalación

```bash
python -c "import numpy, pandas, sklearn, torch, tensorflow; print('Todo instalado correctamente!')"
```

### Opción 2: Instalación con pip

Si prefieres no usar Conda o ya tienes Python 3.11 instalado:

#### Paso 1: Clonar el Repositorio

```bash
git clone https://github.com/rodolfosanmartin/tesis.git
cd tesis
```

#### Paso 2: Crear un Entorno Virtual

En **Linux/macOS**:
```bash
python3.11 -m venv venv
source venv/bin/activate
```

En **Windows**:
```bash
python -m venv venv
venv\Scripts\activate
```

Deberías ver `(venv)` al inicio de tu línea de comandos.

#### Paso 3: Actualizar pip

```bash
pip install --upgrade pip
```

#### Paso 4: Instalar Dependencias

```bash
pip install -r requirements.txt
```

Este proceso puede tardar 10-20 minutos dependiendo de tu conexión a internet.

#### Paso 5: Instalar el Proyecto en Modo Desarrollo

```bash
pip install -e .
```

#### Verificar la Instalación

```bash
python -c "import numpy, pandas, sklearn, torch, tensorflow; print('Todo instalado correctamente!')"
```

### Instalación Rápida (Una Línea)

Si ya tienes Conda:
```bash
git clone https://github.com/rodolfosanmartin/tesis.git && cd tesis && conda env create -f environment.yml && conda activate ml-env && pip install -e .
```

## Notas Importantes sobre Frameworks

### Deep Learning - CPU vs GPU

Por defecto, TensorFlow y PyTorch se instalan en sus **variantes CPU**. Esto funciona en cualquier computadora pero es más lento para entrenar modelos grandes.

#### Para usar GPU con CUDA (NVIDIA)

**PyTorch con GPU:**
```bash
# Desinstalar versión CPU
pip uninstall torch torchvision torchaudio

# Instalar versión GPU (CUDA 11.8)
pip install torch torchvision torchaudio --index-url https://download.pytorch.org/whl/cu118
```

Consulta [pytorch.org](https://pytorch.org/get-started/locally/) para otras versiones de CUDA.

**TensorFlow con GPU:**
```bash
pip uninstall tensorflow
pip install tensorflow[and-cuda]
```

Consulta la [guía oficial de TensorFlow](https://www.tensorflow.org/install/pip) para configuración GPU.

### macOS con Apple Silicon (M1/M2/M3)

Si tienes un Mac con chip Apple Silicon, TensorFlow tiene optimizaciones especiales:

```bash
# Desinstalar TensorFlow estándar
pip uninstall tensorflow

# Instalar versiones optimizadas para Apple Silicon
pip install tensorflow-macos tensorflow-metal
```

**Beneficios:**
- Aprovecha el GPU integrado (Metal)
- Mejor rendimiento y eficiencia energética
- Aceleración de hardware nativa

### Solución de Problemas de Instalación

Si encuentras errores durante la instalación:

1. **Error con TensorFlow en Windows**: Asegúrate de tener Visual C++ Redistributable instalado
2. **Error con paquetes que requieren compilación**: Instala las herramientas de desarrollo de tu sistema
   - macOS: `xcode-select --install`
   - Ubuntu: `sudo apt-get install build-essential`
3. **Conflictos de versiones**: Elimina el entorno y vuelve a crearlo desde cero

## Paquetes Incluidos

El proyecto incluye más de 50 paquetes cuidadosamente seleccionados para cubrir todas las necesidades de un proyecto de Machine Learning. A continuación se describen las categorías principales:

### Stack Científico Base

- **NumPy** (1.24.0): Computación numérica, arrays multidimensionales, álgebra lineal
- **Pandas** (2.0.0): Manipulación y análisis de datos tabulares (DataFrames)
- **SciPy** (1.10.0): Algoritmos científicos, optimización, estadística
- **Scikit-learn** (1.3.0): Algoritmos clásicos de ML (regresión, clasificación, clustering, etc.)

Estos son los pilares fundamentales para cualquier proyecto de ciencia de datos.

### Visualización y Análisis Exploratorio

- **Matplotlib** (3.7.0): Visualizaciones estáticas, histogramas, scatter plots
- **Seaborn** (0.12.0): Visualizaciones estadísticas de alto nivel, basado en matplotlib
- **Plotly** (5.14.0): Gráficos interactivos para dashboards y exploraciones
- **JupyterLab** (4.0.0): Entorno de notebooks interactivo para análisis
- **IPython** (8.12.0): Shell interactivo mejorado

Estas herramientas permiten explorar datos de forma visual e interactiva.

### Deep Learning Frameworks

- **TensorFlow** (2.13.0): Framework de Google para redes neuronales
- **PyTorch** (2.0.0): Framework de Facebook/Meta, muy usado en investigación
- **torchvision** (0.15.0): Utilidades para visión por computadora con PyTorch
- **torchaudio** (2.0.0): Procesamiento de audio con PyTorch

Ambos frameworks incluyen:
- Construcción de redes neuronales
- Entrenamiento en GPU/CPU
- Autodiferenciación automática
- Modelos preentrenados

### Gradient Boosting

- **XGBoost** (1.7.0): Implementación optimizada de gradient boosting
- **LightGBM** (3.3.5): Versión ligera y rápida de gradient boosting (Microsoft)
- **CatBoost** (1.2.0): Manejo automático de variables categóricas (Yandex)

Estos algoritmos suelen dar los mejores resultados en competencias de ML con datos tabulares.

### Procesamiento de Lenguaje Natural (NLP)

- **Transformers** (4.28.0): Modelos preentrenados de Hugging Face (BERT, GPT, etc.)
- **Datasets** (2.12.0): Acceso a datasets populares de NLP
- **spaCy** (3.5.0): Procesamiento de texto industrial (tokenización, NER, POS tagging)
- **NLTK** (3.8.0): Toolkit clásico de NLP
- **sentencepiece** (0.1.99): Tokenización agnóstica del lenguaje

Herramientas para trabajar con texto, desde preprocesamiento hasta modelos de lenguaje.

### Visión por Computadora

- **OpenCV** (4.7.0): Procesamiento de imágenes y video
- **scikit-image** (0.20.0): Algoritmos de procesamiento de imágenes
- **Pillow** (9.5.0): Manipulación básica de imágenes

Para tareas de detección, segmentación, clasificación de imágenes, etc.

### Experimentación y Tracking

- **MLflow** (2.3.0): Tracking de experimentos, gestión de modelos
- **Optuna** (3.1.0): Optimización de hiperparámetros con algoritmos avanzados
- **TensorBoard** (2.13.0): Visualización de métricas de entrenamiento
- **Weights & Biases** (wandb 0.15.0): Plataforma de experimentación en la nube

Estas herramientas ayudan a:
- Registrar métricas de experimentos
- Comparar resultados de diferentes modelos
- Optimizar hiperparámetros automáticamente
- Reproducir experimentos

### Interpretabilidad y Explicabilidad

- **SHAP** (0.41.0): Valores de Shapley para explicar predicciones
- **LIME** (0.2.0.1): Explicaciones locales de modelos de caja negra

Crucial para entender por qué un modelo hace ciertas predicciones y para cumplir con regulaciones.

### Utilidades de Datos

- **PyArrow** (12.0.0): Formato columnar eficiente para grandes datasets
- **Polars** (0.17.0): DataFrame alternativo a Pandas, más rápido
- **Requests** (2.28.0): Cliente HTTP para consumir APIs
- **tqdm** (4.65.0): Barras de progreso para loops largos

### Lista Completa

Ver el archivo [`requirements.txt`](requirements.txt) para la lista completa con versiones exactas.

### Personalización

Puedes agregar o quitar paquetes según tus necesidades:

```bash
# Agregar un nuevo paquete
pip install nombre-paquete
pip freeze > requirements.txt  # Actualizar requirements.txt

# Con Conda
conda install nombre-paquete
conda env export > environment.yml  # Actualizar environment.yml
```

## Guía de Uso

### Iniciar Jupyter Lab

Una vez instalado el entorno, puedes iniciar Jupyter Lab de varias formas:

**Opción 1: Usando el Makefile**
```bash
make jupyter
```

**Opción 2: Directamente**
```bash
jupyter lab
```

Esto abrirá Jupyter Lab en tu navegador en `http://localhost:8888`.

### Notebooks Disponibles

El proyecto incluye notebooks de ejemplo:

1. **[01_exploracion_datos.ipynb](notebooks/01_exploracion_datos.ipynb)**: Plantilla para análisis exploratorio de datos
   - Carga y visualización inicial de datos
   - Estadísticas descriptivas
   - Detección de valores faltantes
   - Análisis de correlaciones
   - Visualizaciones

2. **[02_modelado_basico.ipynb](notebooks/02_modelado_basico.ipynb)**: Plantilla para entrenamiento de modelos
   - División de datos (train/test)
   - Preprocesamiento
   - Entrenamiento de modelos baseline
   - Evaluación y métricas
   - Guardado de modelos

### Importar Módulos del Proyecto

Gracias al `setup.py`, puedes importar módulos desde `src/` en tus notebooks o scripts:

```python
# En cualquier notebook o script
from src.utils import load_config
from src.features import create_features
from src.models import train_model
from src.visualization import plot_results
```

### Configuración del Proyecto

Edita `config/config.yaml` para personalizar parámetros:

```yaml
project:
  name: "Mi Proyecto"
  version: "1.0.0"

paths:
  data_raw: "data/raw"
  data_processed: "data/processed"
  models: "models"

model:
  random_state: 42
  test_size: 0.2
```

Luego carga la configuración en tu código:

```python
import yaml

with open('config/config.yaml', 'r') as f:
    config = yaml.safe_load(f)

test_size = config['model']['test_size']
```

## Flujo de Trabajo Recomendado

Sigue este flujo de trabajo estándar para proyectos de ML:

### 1. Preparación de Datos

```bash
# Coloca tus datos crudos
cp /ruta/a/datos.csv data/raw/

# O descarga desde una API
python src/utils/download_data.py
```

### 2. Exploración (EDA)

Abre `notebooks/01_exploracion_datos.ipynb` y:
- Carga los datos desde `data/raw/`
- Analiza distribuciones, correlaciones, valores faltantes
- Genera visualizaciones
- Documenta hallazgos importantes

### 3. Limpieza y Preprocesamiento

```python
# En un notebook o script
import pandas as pd

# Cargar datos crudos
df = pd.read_csv('data/raw/datos.csv')

# Limpiar datos
df_clean = df.dropna()
df_clean = df_clean[df_clean['columna'] > 0]

# Guardar datos procesados
df_clean.to_csv('data/processed/datos_limpios.csv', index=False)
```

### 4. Feature Engineering

Crea características derivadas en `src/features/`:

```python
# src/features/build_features.py
def create_features(df):
    """Genera nuevas características."""
    df['feature_nueva'] = df['col1'] * df['col2']
    return df
```

### 5. Modelado

Abre `notebooks/02_modelado_basico.ipynb` y:
- Carga datos procesados desde `data/processed/`
- Entrena modelos baseline (Logistic Regression, Random Forest, etc.)
- Evalúa con métricas apropiadas
- Guarda el mejor modelo en `models/`

### 6. Experimentación con MLflow

```python
import mlflow

with mlflow.start_run():
    # Entrenar modelo
    model = train_model(X_train, y_train)

    # Registrar parámetros
    mlflow.log_param("n_estimators", 100)
    mlflow.log_param("max_depth", 10)

    # Registrar métricas
    mlflow.log_metric("accuracy", accuracy)
    mlflow.log_metric("f1_score", f1)

    # Guardar modelo
    mlflow.sklearn.log_model(model, "model")
```

Ver experimentos:
```bash
mlflow ui
# Abre http://localhost:5000
```

### 7. Optimización de Hiperparámetros

```python
import optuna

def objective(trial):
    # Definir espacio de búsqueda
    n_estimators = trial.suggest_int('n_estimators', 50, 300)
    max_depth = trial.suggest_int('max_depth', 3, 15)

    # Entrenar y evaluar
    model = RandomForestClassifier(n_estimators=n_estimators, max_depth=max_depth)
    score = cross_val_score(model, X, y, cv=5).mean()

    return score

# Optimizar
study = optuna.create_study(direction='maximize')
study.optimize(objective, n_trials=100)

print(f"Mejores parámetros: {study.best_params}")
```

### 8. Guardar y Versionar Resultados

```python
import joblib

# Guardar modelo
joblib.dump(model, 'models/modelo_final_v1.pkl')

# Guardar predicciones
predictions.to_csv('data/processed/predictions.csv', index=False)

# Commit a git
# git add models/modelo_final_v1.pkl
# git commit -m "Agregar modelo final v1"
```

### 9. Documentar Resultados

Actualiza `docs/` con:
- Resultados de experimentos
- Métricas finales
- Decisiones tomadas
- Próximos pasos

## Comandos Útiles

El proyecto incluye un `Makefile` con comandos para automatizar tareas comunes:

```bash
make help       # Ver todos los comandos disponibles
make install    # Instalar todas las dependencias
make install-dev # Instalar dependencias + herramientas de desarrollo
make jupyter    # Iniciar Jupyter Lab
make test       # Ejecutar tests con pytest
make lint       # Revisar código con flake8
make format     # Formatear código con black e isort
make clean      # Limpiar archivos temporales y cache
```

### Ejemplos de Uso

```bash
# Instalar el entorno completo
make install

# Formatear todo el código antes de un commit
make format

# Ejecutar tests
make test

# Limpiar archivos de cache
make clean
```

### Comandos sin Makefile

Si no tienes `make` instalado, puedes ejecutar los comandos directamente:

```bash
# Iniciar Jupyter
jupyter lab

# Formatear código
black src/ tests/
isort src/ tests/

# Ejecutar tests
pytest tests/

# Limpiar cache
find . -type d -name "__pycache__" -exec rm -rf {} +
find . -type d -name ".ipynb_checkpoints" -exec rm -rf {} +
```

## Configuración del Entorno

### Variables de Entorno

Para configuraciones sensibles (API keys, credenciales), crea un archivo `.env`:

```bash
# .env (no versionado, ya está en .gitignore)
API_KEY=tu_clave_secreta
DATABASE_URL=postgresql://user:pass@localhost/db
MLFLOW_TRACKING_URI=http://localhost:5000
```

Carga las variables en Python:

```python
from dotenv import load_dotenv
import os

load_dotenv()
api_key = os.getenv('API_KEY')
```

### Configuración de Git

Configura tu identidad en Git si aún no lo has hecho:

```bash
git config --global user.name "Tu Nombre"
git config --global user.email "tu@email.com"
```

### Pre-commit Hooks (Opcional)

Para mantener calidad de código, puedes configurar hooks:

```bash
pip install pre-commit
pre-commit install
```

Esto ejecutará automáticamente formateo y linting antes de cada commit.

## Solución de Problemas

### Error: "ModuleNotFoundError: No module named 'src'"

**Solución**: Instala el proyecto en modo desarrollo:
```bash
pip install -e .
```

### Error: "Jupyter Lab no inicia"

**Solución**: Verifica que el entorno esté activado:
```bash
conda activate ml-env  # o source venv/bin/activate
which jupyter  # Debe apuntar al entorno
jupyter lab --version
```

### Error: "Out of Memory" al entrenar modelos

**Soluciones**:
1. Reduce el tamaño del batch: `batch_size=16` en lugar de `batch_size=32`
2. Usa menos datos para pruebas: `df.sample(frac=0.1)`
3. Cierra otras aplicaciones
4. Usa Gradient Checkpointing en PyTorch/TensorFlow

### Error: "CUDA out of memory" (GPU)

**Soluciones**:
1. Reduce batch size
2. Usa modelos más pequeños
3. Libera la cache: `torch.cuda.empty_cache()`
4. Usa entrenamiento con precisión mixta (FP16)

### Conda es muy lento

**Soluciones**:
1. Usa mamba (versión rápida de conda):
   ```bash
   conda install mamba -c conda-forge
   mamba install paquete
   ```
2. Cambia a pip cuando sea posible

### Conflictos de versiones entre paquetes

**Solución**: Elimina y recrea el entorno:
```bash
# Conda
conda deactivate
conda env remove -n ml-env
conda env create -f environment.yml

# pip
deactivate
rm -rf venv
python -m venv venv
source venv/bin/activate
pip install -r requirements.txt
```

## Documentación Adicional

Para información más detallada, consulta:

- **[GUIA_INICIO.md](docs/GUIA_INICIO.md)**: Tutorial completo paso a paso
- **[ESTRUCTURA.md](docs/ESTRUCTURA.md)**: Descripción detallada de la organización del proyecto
- **[Notebooks README](notebooks/README.md)**: Convenciones para notebooks

### Recursos Externos

- [Scikit-learn Documentation](https://scikit-learn.org/stable/)
- [PyTorch Tutorials](https://pytorch.org/tutorials/)
- [TensorFlow Guides](https://www.tensorflow.org/guide)
- [MLflow Documentation](https://mlflow.org/docs/latest/index.html)
- [Pandas User Guide](https://pandas.pydata.org/docs/user_guide/index.html)

## Contribuciones

Si trabajas en equipo, sigue estas pautas:

### Workflow de Git

```bash
# Crear rama para nueva feature
git checkout -b feature/nueva-funcionalidad

# Hacer cambios y commits
git add .
git commit -m "Descripción clara del cambio"

# Pushear rama
git push origin feature/nueva-funcionalidad

# Crear Pull Request en GitHub
```

### Estilo de Código

- Sigue PEP 8 para Python
- Usa docstrings para funciones y clases
- Escribe tests para funciones críticas
- Formatea código con `black` antes de commits

### Convención de Commits

```
tipo: descripción breve

Descripción más detallada si es necesario

Tipos: feat, fix, docs, style, refactor, test, chore
```

Ejemplo:
```
feat: agregar modelo LSTM para predicción de series temporales

Implementa arquitectura LSTM con 2 capas ocultas.
Incluye callbacks para early stopping y reduce LR.
```

## Autor

**Rodolfo San Martin**

Proyecto de Tesis - Machine Learning

## Licencia

Este proyecto es para uso académico (Tesis).

---

**¿Preguntas o problemas?** Abre un issue en el repositorio o consulta la documentación en `docs/`.
