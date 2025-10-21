# Guía de Inicio Rápido

## Instalación

### Opción 1: Usando Conda (Recomendado)

```bash
# Crear entorno
conda env create -f environment.yml

# Activar entorno
conda activate ml-env

# Instalar proyecto en modo desarrollo
pip install -e .
```

### Opción 2: Usando pip

```bash
# Crear entorno virtual
python -m venv venv

# Activar entorno (macOS/Linux)
source venv/bin/activate

# Activar entorno (Windows)
venv\Scripts\activate

# Instalar dependencias
pip install -r requirements.txt

# Instalar proyecto en modo desarrollo
pip install -e .
```

## Comandos Útiles

El proyecto incluye un `Makefile` con comandos útiles:

```bash
# Ver todos los comandos disponibles
make help

# Instalar dependencias
make install

# Iniciar Jupyter Lab
make jupyter

# Formatear código
make format

# Limpiar archivos temporales
make clean
```

## Primeros Pasos

1. **Explora los notebooks de ejemplo**:
   ```bash
   make jupyter
   ```
   Abre `notebooks/01_exploracion_datos.ipynb`

2. **Coloca tus datos** en `data/raw/`

3. **Empieza a experimentar** en los notebooks

4. **Exporta código reutilizable** a módulos en `src/`

5. **Versiona tus cambios** con git:
   ```bash
   git add .
   git commit -m "Descripción de cambios"
   git push
   ```

## Configuración

Edita `config/config.yaml` para personalizar rutas y parámetros del proyecto.

## Recursos

- [Documentación de Scikit-learn](https://scikit-learn.org/)
- [PyTorch Tutorials](https://pytorch.org/tutorials/)
- [TensorFlow Guides](https://www.tensorflow.org/guide)
- [MLflow Documentation](https://mlflow.org/docs/latest/index.html)
