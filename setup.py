from setuptools import setup, find_packages

setup(
    name="tesis",
    version="0.1.0",
    author="Rodolfo San Martin",
    description="Proyecto de Tesis - Machine Learning",
    packages=find_packages(),
    python_requires=">=3.11",
    install_requires=[
        "numpy>=1.24.0",
        "pandas>=2.0.0",
        "scikit-learn>=1.3.0",
        "matplotlib>=3.7.0",
        "seaborn>=0.12.0",
    ],
)
