#!/usr/bin/env sh

create_database() {
  echo "Creating additional database $1"
  psql -v ON_ERROR_STOP=1 --username "$POSTGRES_USER" "$POSTGRES_DB" -c "create database $1"
  psql -v ON_ERROR_STOP=1 --username "$POSTGRES_USER" "$1" < "$2"
  echo "Database $1 created"
}

create_database northwinds /sqls/nw.sql
create_database classicmodels /sqls/cm.sql
