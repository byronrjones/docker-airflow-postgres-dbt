from datetime import datetime
from airflow import DAG
from airflow.operators.bash import BashOperator

default_args = {
    "owner": "airflow",
    "retries": 0,
}

with DAG(
    dag_id="dbt_run",
    default_args=default_args,
    start_date=datetime(2025, 1, 1),
    schedule_interval=None,
    catchup=False,
) as dag:

    # This DAG expects a dbt project to be mounted at /opt/airflow/dbt (see docker-compose)
    dbt_run = BashOperator(
        task_id="dbt_run",
        bash_command=(
            "cd /opt/airflow/dbt && "
            "dbt --version && "
            "dbt deps || true && "
            "dbt seed --profiles-dir . || true && "
            "dbt run --profiles-dir ."
        ),
    )

    dbt_run