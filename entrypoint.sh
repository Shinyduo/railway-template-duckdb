#!/bin/bash
set -e

PORT="${PORT:-9999}"
DUCKDB_USER="${DUCKDB_USER:-admin}"
DUCKDB_PASSWORD="${DUCKDB_PASSWORD}"
DB_PATH="${DB_PATH:-/data/duckdb.db}"

if [ -n "$DUCKDB_PASSWORD" ]; then
    AUTH="${DUCKDB_USER}:${DUCKDB_PASSWORD}"
else
    AUTH=""
fi

export DUCKDB_HTTPSERVER_FOREGROUND=1

exec duckdb "$DB_PATH" -c "
LOAD httpserver;
SELECT httpserve_start('0.0.0.0', ${PORT}, '${AUTH}');
"
