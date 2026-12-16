"""Check that a folder of CSVs can be loaded by sql/02_load.sql.

Reads the column names and types from sql/01_schema.sql and checks each CSV, as text:
  - the header matches the table's columns, in order
  - integer / bigint / smallint columns contain only whole numbers ("175", never "175.0")
  - date columns are YYYY-MM-DD
  - boolean columns are true/false
Empty values are fine (they load as NULL). Exits with status 1 if anything is wrong.

Usage: python scripts/check_csv_types.py data/sample
"""
import re
import sys
from pathlib import Path

import pandas as pd

ROOT = Path(__file__).resolve().parent.parent
SCHEMA = ROOT / "sql" / "01_schema.sql"
INTEGER_TYPES = {"integer", "bigint", "smallint"}
PATTERNS = {
    "int": re.compile(r"^-?\d+$"),
    "date": re.compile(r"^\d{4}-\d{2}-\d{2}$"),
    "boolean": re.compile(r"^(true|false|t|f|True|False)$"),
}


def schema_columns(schema_path=SCHEMA):
    """{table: [(column, type), ...]} in declaration order, parsed from the CREATE TABLE statements."""
    tables = {}
    text = schema_path.read_text(encoding="utf-8")
    for name, body in re.findall(r"CREATE TABLE (\w+) \((.*?)\n\);", text, re.S):
        cols = []
        for line in body.splitlines():
            line = re.sub(r"--.*", "", line).strip()
            m = re.match(r"(\w+)\s+(\w+)", line)
            if m and m.group(1) not in {"PRIMARY", "FOREIGN", "UNIQUE", "CHECK", "CONSTRAINT"}:
                cols.append((m.group(1), m.group(2).lower()))
        tables[name] = cols
    return tables


def integer_columns(schema_path=SCHEMA):
    """{table: [integer columns]}, for casting with pandas' nullable Int64 before writing CSVs."""
    return {t: [c for c, typ in cols if typ in INTEGER_TYPES] for t, cols in schema_columns(schema_path).items()}


def check_folder(folder):
    problems = []
    for table, cols in schema_columns().items():
        path = Path(folder) / f"{table}.csv"
        if not path.exists():
            problems.append(f"{table}: {path} is missing")
            continue
        df = pd.read_csv(path, dtype=str, keep_default_na=False)
        expected = [c for c, _ in cols]
        if list(df.columns) != expected:
            problems.append(f"{table}: header {list(df.columns)} does not match schema {expected}")
            continue
        for col, typ in cols:
            kind = "int" if typ in INTEGER_TYPES else typ if typ in PATTERNS else None
            if kind is None:
                continue
            values = df[col][df[col] != ""]
            bad = values[~values.str.match(PATTERNS[kind])]
            if len(bad):
                problems.append(f"{table}.{col} ({typ}): {len(bad):,} bad values, e.g. {bad.head(3).tolist()}")
    return problems


if __name__ == "__main__":
    folder = sys.argv[1] if len(sys.argv) > 1 else "data/sample"
    problems = check_folder(folder)
    for p in problems:
        print("FAIL", p)
    print(f"{folder}: {'OK' if not problems else f'{len(problems)} problem(s)'}")
    sys.exit(1 if problems else 0)
