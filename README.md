# Entorno Dockerizado de Spark arm64 para Mac M4

Repositorio listo para desplegar un pequeño clúster de Apache Spark **nativo arm64** en un **MacBook con Apple Silicon** (por ejemplo, M4), usando Docker Compose.

Incluye:

- `spark-master`
- `spark-worker-1`
- `spark-worker-2`
- `spark-history`
- `spark-notebook` con **JupyterLab** y **PySpark**
- montaje de carpetas locales para `apps`, `notebooks` y `data`

## Estructura del proyecto

```text
spark_arm64_mac_m4_repo/
├── docker-compose.yml
├── Dockerfile.spark-arm64
├── requirements.txt
├── Makefile
├── README.md
├── .gitignore
├── .dockerignore
├── apps/
│   └── test_spark_job.py
├── notebooks/
│   └── 00_test_spark.ipynb
└── data/
```

## Requisitos previos

Antes de empezar, necesitas:

- macOS sobre Apple Silicon
- Docker Desktop instalado y funcionando
- Git, si quieres subirlo a GitHub

No hace falta tener Python instalado en el Mac para ejecutar el entorno, porque Python va dentro del contenedor `spark-notebook`.

## Recomendación para Docker Desktop

Para que Spark vaya fluido en un Mac M4 de 24 GB de RAM, una configuración razonable es:

- CPU: 6 a 8
- RAM: 12 a 14 GB
- Swap: por defecto

## Cómo levantar el entorno

Desde la raíz del proyecto:

```bash
make build
make up
make ps
```

También puedes usar Docker Compose directamente:

```bash
docker compose build --no-cache
docker compose up -d
docker compose ps
```

## Servicios y puertos

Una vez levantado:

- JupyterLab: `http://localhost:8888`
- Spark Master UI: `http://localhost:8080`
- Spark History UI: `http://localhost:18080`
- Worker 1 UI: `http://localhost:8081`
- Worker 2 UI: `http://localhost:8082`

## Comprobar que PySpark está instalado

```bash
make test-pyspark
```

Deberías ver la versión de `pyspark`.

## Ejecutar un job de prueba

```bash
make test-job
```

## Uso en JupyterLab

1. Abre `http://localhost:8888`
2. Abre el notebook `notebooks/00_test_spark.ipynb`
3. Selecciona el kernel **Python (spark-arm64)**

### Qué significa el kernel

El kernel es el intérprete que ejecuta las celdas del notebook.  
Debes usar **Python (spark-arm64)** porque es el Python del contenedor, donde ya están instalados `pyspark` y el resto de dependencias.

## Ejemplo mínimo en un notebook

```python
from pyspark.sql import SparkSession

spark = (
    SparkSession.builder
    .appName("test-arm64-m4")
    .master("spark://spark-master:7077")
    .config("spark.driver.host", "spark-notebook")
    .config("spark.driver.bindAddress", "0.0.0.0")
    .getOrCreate()
)

print(spark.version)
print(spark.range(1_000_000).count())
```

## Carpetas montadas

- `./apps` → `/opt/spark-apps`
- `./notebooks` → `/opt/notebooks`
- `./data` → `/opt/data`

Esto te permite editar archivos en tu Mac y verlos dentro de los contenedores.

## Parar el entorno

```bash
make down
```

## Limpiar contenedores y volúmenes

```bash
make clean
```

## Ver logs

```bash
make logs
make logs-master
make logs-notebook
```

## Problemas frecuentes

### 1. `ModuleNotFoundError: No module named 'pyspark'`
Suele ocurrir cuando el notebook está usando un kernel incorrecto.  
Solución: cambia el kernel a **Python (spark-arm64)**.

### 2. `container spark-master is unhealthy`
Suele indicar que el `command` del servicio está mal formateado o que el healthcheck no encuentra la UI.  
En este repositorio ya está corregido para evitar errores con heredoc y YAML.

### 3. Warning sobre `version` en Compose
Este repositorio ya no usa la clave `version`, porque en Compose v2 está obsoleta.

## Subirlo a GitHub

Inicializa el repositorio:

```bash
git init
git add .
git commit -m "Entorno Spark arm64 para Mac M4"
```

Crea un repositorio vacío en GitHub y luego:

```bash
git remote add origin TU_URL_DEL_REPO
git branch -M main
git push -u origin main
```

## Personalización

Puedes ajustar recursos de los workers en `docker-compose.yml`:

- `--cores 3`
- `--memory 6g`

Si tu equipo va sobrado, puedes subirlos.

## Licencia

Úsalo y modifícalo libremente para fines personales o educativos.
