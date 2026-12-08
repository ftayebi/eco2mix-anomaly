#!/usr/bin/env bash
# Shortcut: run Airflow CLI commands inside the running scheduler container
docker compose exec airflow-scheduler airflow "$@"
