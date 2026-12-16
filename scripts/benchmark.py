"""Benchmark a query with and without the secondary indexes.

Runs the query N times with EXPLAIN (ANALYZE, BUFFERS, FORMAT JSON) in two states:
  1. without the indexes in sql/03_indexes.sql (primary keys stay), after ANALYZE
  2. with all of them, after ANALYZE
and prints the median planning and execution time of each state. The first run
of each state is a warm-up and is not counted. The indexes are recreated at the
end, so the database is left as it was.

It only needs the psql client. With the Docker setup:
    python scripts/benchmark.py
Against another server:
    python scripts/benchmark.py --psql "psql -h localhost -U postgres -d soccer"
Other options: --query sql/queries/q05_appearances_by_club.sql --runs 15
"""
import argparse
import json
import re
import shlex
import statistics
import subprocess
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
DEFAULT_PSQL = "docker compose exec -T db psql -U postgres -d soccer"


def run_sql(psql, sql):
    result = subprocess.run(shlex.split(psql) + ["-X", "-q", "-A", "-t", "-v", "ON_ERROR_STOP=1"],
                            input=sql, capture_output=True, text=True, cwd=ROOT)
    if result.returncode != 0:
        raise SystemExit(f"psql failed:\n{result.stderr}")
    return result.stdout


def explain(psql, query):
    plan = json.loads(run_sql(psql, f"EXPLAIN (ANALYZE, BUFFERS, FORMAT JSON) {query};"))[0]
    top = plan["Plan"]
    return {"planning_ms": plan["Planning Time"], "execution_ms": plan["Execution Time"],
            "total_cost": top["Total Cost"],
            "shared_hit": top.get("Shared Hit Blocks", 0), "shared_read": top.get("Shared Read Blocks", 0)}


def measure(psql, query, runs):
    explain(psql, query)  # warm-up
    results = [explain(psql, query) for _ in range(runs)]
    return {key: statistics.median(r[key] for r in results) for key in results[0]}


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--psql", default=DEFAULT_PSQL, help=f"psql command (default: {DEFAULT_PSQL})")
    parser.add_argument("--query", default="sql/benchmark/query1.sql")
    parser.add_argument("--runs", type=int, default=11)
    args = parser.parse_args()

    query = (ROOT / args.query).read_text(encoding="utf-8")
    query = re.sub(r"--[^\n]*", "", query).strip().rstrip(";")
    index_sql = (ROOT / "sql" / "03_indexes.sql").read_text(encoding="utf-8")
    index_names = re.findall(r"CREATE INDEX (\w+)", index_sql)

    run_sql(args.psql, "".join(f"DROP INDEX IF EXISTS {name};\n" for name in index_names) + "ANALYZE;")
    without = measure(args.psql, query, args.runs)

    run_sql(args.psql, index_sql + "\nANALYZE;")
    with_idx = measure(args.psql, query, args.runs)

    print(f"Query: {args.query}  (median of {args.runs} runs after one warm-up)\n")
    print(f"{'':28s}{'no indexes':>14s}{'with indexes':>14s}")
    for key, label in [("planning_ms", "Planning time (ms)"), ("execution_ms", "Execution time (ms)"),
                       ("total_cost", "Estimated cost"), ("shared_hit", "Buffers hit (top node)"),
                       ("shared_read", "Buffers read (top node)")]:
        print(f"{label:28s}{without[key]:>14,.1f}{with_idx[key]:>14,.1f}")
    change = 100 * (without["execution_ms"] - with_idx["execution_ms"]) / without["execution_ms"]
    print(f"\nExecution time change with indexes: {change:+.1f}% faster" if change >= 0
          else f"\nExecution time change with indexes: {-change:.1f}% slower")


if __name__ == "__main__":
    main()
