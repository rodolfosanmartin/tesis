## Propósito

Guía corta y accionable para asistentes de codificación (Copilot/AI agents) que trabajan en este repositorio de Tesis: foco en entornos de ML reproducibles y notebooks. Contiene los comandos y convenciones que son inmediatamente útiles para editar dependencias, ejecutar notebooks y preparar experimentos.

## Resumen del proyecto (big picture)

- Este repo actúa principalmente como un entorno y colección de dependencias para experimentos de machine learning (no hay un servicio web ni microservicios). Ver `requirements.txt` y `environment.yml`.
- Objetivo: facilitar reproducibilidad local via entornos Conda (`ml-env`) o virtualenv + pip.
- Decisiones clave: versiones fijadas para reproducibilidad; builds en CPU por defecto (evita sorpresas en CI/ordenadores sin GPU).

## Archivos clave

- `README.md` — instrucciones de instalación y notas de plataforma (macOS / Apple Silicon).
- `requirements.txt` — manifest para `pip` con versiones fijas. Si agregas o cambias un paquete, actualiza este archivo.
- `environment.yml` — definición de entorno Conda llamado `ml-env`. Mantener sincronía con `requirements.txt` cuando corresponda.

## Quick-start (comandos que usarás a menudo)

```bash
# Crear venv con pip
python -m venv .venv
source .venv/bin/activate
pip install --upgrade pip
pip install -r requirements.txt

# O usar Conda (archivo oficial)
conda env create -f environment.yml
conda activate ml-env

# Levantar JupyterLab
jupyter lab

# Interacciones rápidas con MLflow (si necesario)
mlflow ui  # UI local (abre http://localhost:5000)
```

## Convenciones específicas del repositorio

- CPU-first: `tensorflow`, `torch`, `torchvision`, `torchaudio` aparecen en `requirements.txt` en variantes CPU. Si introduces soporte GPU, documenta la razón y añade instrucciones de instalación en `README.md`.
- Pining de versiones: siempre preferir pinning (ej. `package==x.y.z`) para evitar roturas en experimentos reproducibles.
- Doble fuente de verdad para dependencias: cuando agregues una librería nueva, actualiza tanto `requirements.txt` como `environment.yml` (lista `pip:`). Si no aplica a Conda, documenta la decisión en el commit/PR.

## Patrones de trabajo detectables (ejemplos extraíbles)

- Notebooks/Jupyter como punto de entrada: la experiencia desarrolladora esperada es editar/ejecutar notebooks y script Python ad-hoc. No se encontraron tests automatizados ni CI en el repo actual.
- Experimentos y tracking: `mlflow`, `optuna`, `tensorboard` están instalados — cuando crees scripts de experimento, registra runs en `mlflow` y agrega la activación de `tensorboard` si usas callbacks de TensorFlow/PyTorch.

## Recomendaciones para un agente que modifica el repo

1. Antes de agregar dependencias pesadas, verificar `requirements.txt` y `environment.yml` y preferir versiones compatibles con Python 3.11.
2. Si propones un cambio de dependencia, incluye en el PR:
   - Actualización en ambos archivos (o una nota por qué sólo uno se actualiza).
   - Comando validatorio (p. ej. `pip install -r requirements.txt` localmente o `conda env create -f environment.yml`).
3. Para macOS / Apple Silicon: si sugieres usar TensorFlow en M1/M2, indica claramente el cambio propuesto y provee el comando alternativo (`pip install tensorflow-macos tensorflow-metal`) y la instrucción para eliminar la línea `tensorflow` genérica.

## Qué evitar / supuestos

- No crear cambios que asuman un servicio en ejecución (no hay backend definido). Mantener foco en entornos, dependencias, notebooks y scripts de experimentos.
- No actualizar a versiones mayores sin pruebas locales: el repo prioriza estabilidad reproducible.

## Preguntas útiles para clarificar antes de cambios grandes

- ¿Este cambio necesita soporte GPU? (si no, preferir CPU builds)
- ¿Se requiere que el `environment.yml` y `requirements.txt` queden sincronizados? Si no, documentar por qué.

---

Si algo aquí quedó incompleto o quieres que añada ejemplos concretos de notebooks/scripts presentes en el repo, dime cuáles y los incluiré en la próxima iteración.
