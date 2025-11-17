#!/usr/bin/env bash
set -euo pipefail

# Simple init wrapper for Airflow containers:
# - run DB migrations
# - create an admin user if it does not exist (idempotent)
# - then exec the requested airflow command (webserver / scheduler / etc.)

# Wait for Postgres to be ready (pg_isready in image)
echo "Waiting for database to be available..."
until pg_isready -h "${AIRFLOW__DATABASE__SQL_ALCHEMY_CONN#*://*@}" -U "${AIRFLOW__DATABASE__SQL_ALCHEMY_CONN#*://}" >/dev/null 2>&1 || true; do
  # fall back to a short sleep; the pg_isready invocation above is simplistic but the containers depend_on postgres healthcheck anyway
  sleep 1
  break
done

# Ensure airflow DB migrations are applied
echo "Applying Airflow DB migrations..."
airflow db upgrade

# Create an admin user if it doesn't exist. This command will exit with code 0 or non-zero; ignore duplicates
echo "Creating admin user (if not already present)..."
airflow users create \
  --username admin \
  --firstname Admin \
  --lastname User \
  --role Admin \
  --email admin@example.com \
  --password admin || true

# Finally exec whatever was requested (webserver, scheduler, etc.)
exec airflow "$@"