COMPOSE=docker compose
SERVICE_NOTEBOOK=spark-notebook

build:
	$(COMPOSE) build --no-cache

up:
	$(COMPOSE) up -d --build

down:
	$(COMPOSE) down

restart:
	$(COMPOSE) down
	$(COMPOSE) up -d --build

ps:
	$(COMPOSE) ps

logs:
	$(COMPOSE) logs -f

logs-master:
	$(COMPOSE) logs -f spark-master

logs-notebook:
	$(COMPOSE) logs -f spark-notebook

shell-notebook:
	$(COMPOSE) exec $(SERVICE_NOTEBOOK) bash

test-pyspark:
	$(COMPOSE) exec $(SERVICE_NOTEBOOK) python3 -c "import pyspark; print(pyspark.__version__)"

test-job:
	$(COMPOSE) exec $(SERVICE_NOTEBOOK) python3 /opt/spark-apps/test_spark_job.py

clean:
	$(COMPOSE) down -v --remove-orphans
