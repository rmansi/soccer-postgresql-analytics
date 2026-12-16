#!/usr/bin/env bash
# Run every analysis query in sql/queries against the Docker database and print the results.
#   bash scripts/run_queries.sh            # all queries
#   bash scripts/run_queries.sh q19        # only files starting with q19
set -euo pipefail
cd "$(dirname "$0")/.."
for f in sql/queries/${1:-}*.sql; do
    echo "=== $(basename "$f")"
    docker compose exec -T db psql -U postgres -d soccer -v ON_ERROR_STOP=1 -f "/sql/queries/$(basename "$f")"
done
