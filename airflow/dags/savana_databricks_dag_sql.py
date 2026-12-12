from datetime import datetime

from airflow import DAG
from airflow.providers.databricks.operators.databricks import DatabricksRunNowOperator


# Default DAG settings
default_args = {
    "owner": "san",
    "retries": 1,
}


# Create the DAG
with DAG(
    dag_id="savana_databricks_pipeline_sql",
    default_args=default_args,
    description="Orchestrate Savana Medallion Architecture using Databricks",
    start_date=datetime(2026, 12, 4),
    schedule="@daily",
    catchup=False,
    tags=["Databricks", "Savana", "ETL"],
) as dag:

    trigger_databricks_job = DatabricksRunNowOperator(
        task_id="trigger_savana_databricks_job",

        databricks_conn_id="databricks_default",

        job_id=658562439372081,

        wait_for_termination=True,

        polling_period_seconds=30,
    )

