```markdown
# Local Airflow + dbt + Postgres stack (docker-compose)

This repo contains a minimal Docker Compose setup to run:
- Postgres (metadata + storage)
- Apache Airflow (webserver + scheduler)
- dbt CLI installed into the Airflow container so you can run dbt from Airflow tasks or interactively

What's included:
- docker-compose.yml — defines the services
- airflow/Dockerfile — builds an Airflow image with dbt installed
- airflow/entrypoint.sh — initializes Airflow DB and creates an admin user
- dags/dbt_dag.py — example DAG that runs dbt commands (expects a dbt project at ./dbt_project)

Quick start:
1. Clone or copy these files into a directory.
2. Create the directories used as mounts:
   - mkdir -p dags logs plugins dbt_project
3. Put your dbt project in ./dbt_project (or create a minimal one). The DAG expects the dbt project to be mounted into /opt/airflow/dbt.
4. OPTIONAL: generate a Fernet key and update docker-compose.yml (replace CHANGE_ME__GENERATE_A_FERNET_KEY):
   - python -c "from cryptography.fernet import Fernet; print(Fernet.generate_key().decode())"
5. Start the stack:
   - docker compose up --build

Access Airflow web UI:
- http://localhost:8080
- default user created by the entrypoint: username `admin`, password `admin` (change in production)

Example DAG:
- The included dags/dbt_dag.py demonstrates running `dbt deps`, `dbt seed`, and `dbt run` from a BashOperator against the mounted dbt project.

Notes & next steps:
- This setup uses LocalExecutor; for distributed/production setups use CeleryExecutor/Kubernetes with proper configuration.
- Pin dbt and Airflow versions as necessary for your environment. When pip installing into official Airflow images it's recommended to use Apache Airflow constraints to avoid dependency conflicts.
- Secure secrets (Postgres password, Fernet key) via environment files, Docker Secrets, or your orchestration platform in production.
```