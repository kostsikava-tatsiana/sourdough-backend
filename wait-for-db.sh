#!/bin/sh
set -e

host="$1"
shift
cmd="$@"

echo "⏳ Waiting for PostgreSQL at $host..."

until pg_isready -h "$host" -U "user" > /dev/null 2>&1; do
  echo "PostgreSQL is unavailable - sleeping"
  sleep 2
done

echo "✅ PostgreSQL is up - executing command"
exec $cmd
