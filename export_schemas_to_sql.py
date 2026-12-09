"""
Export all tables from 3 hardcoded PostgreSQL schemas to individual .sql files
(one .sql file per table per schema), reading database credentials from .env.
"""

from __future__ import annotations

import json
import os
from datetime import date, datetime, time
from decimal import Decimal
from pathlib import Path
from typing import Any

import psycopg2
from dotenv import load_dotenv
from psycopg2 import sql

# Hardcoded list of 3 schemas to export
SCHEMAS: tuple[str, str, str] = (
    "veloscope_rennes",
    "veloscope_paris",
    "veloscope_strasbourg",
)

OUTPUT_DIR = Path("exports")
BATCH_SIZE = 1000


def load_db_config() -> dict[str, Any]:
    """Load PostgreSQL connection settings from .env."""
    base_dir = Path(__file__).resolve().parent
    for env_candidate in (base_dir / ".env", base_dir / "backend" / ".env"):
        if env_candidate.exists():
            load_dotenv(env_candidate)
            break
    else:
        load_dotenv()

    def get_env(*keys: str, default: str | None = None) -> str | None:
        for key in keys:
            val = os.getenv(key)
            if val is not None and val != "":
                return val
        return default

    host = get_env("postgres_host", "POSTGRES_HOST", "PGHOST")
    port = get_env("postgres_port", "POSTGRES_PORT", "PGPORT", default="5432")
    database = get_env("postgres_database", "POSTGRES_DATABASE", "POSTGRES_DB", "PGDATABASE")
    user = get_env("postgres_user", "POSTGRES_USER", "PGUSER")
    password = get_env("postgres_password", "POSTGRES_PASSWORD", "PGPASSWORD")

    missing = [
        name
        for name, value in (
            ("postgres_host", host),
            ("postgres_database", database),
            ("postgres_user", user),
            ("postgres_password", password),
        )
        if not value
    ]
    if missing:
        raise ValueError(f"Missing required environment variables in .env: {', '.join(missing)}")

    return {
        "host": host,
        "port": int(port or 5432),
        "dbname": database,
        "user": user,
        "password": password,
    }


def quote_ident(name: str) -> str:
    """Quote a PostgreSQL identifier safely."""
    return '"' + name.replace('"', '""') + '"'


def format_sql_value(value: Any) -> str:
    """Convert a Python value returned by psycopg2 into a PostgreSQL SQL literal."""
    if value is None:
        return "NULL"
    if isinstance(value, bool):
        return "TRUE" if value else "FALSE"
    if isinstance(value, (int, float, Decimal)):
        return str(value)
    if isinstance(value, (datetime, date, time)):
        return f"'{value.isoformat()}'"
    if isinstance(value, (dict, list)):
        dumped = json.dumps(value, ensure_ascii=False).replace("'", "''")
        return f"'{dumped}'"
    if isinstance(value, (bytes, bytearray, memoryview)):
        hex_str = bytes(value).hex()
        return f"E'\\\\x{hex_str}'"
    escaped = str(value).replace("'", "''")
    return f"'{escaped}'"


def get_tables_in_schema(cursor: psycopg2.extensions.cursor, schema: str) -> list[str]:
    """Return all base table names in the given schema."""
    cursor.execute(
        """
        SELECT table_name
        FROM information_schema.tables
        WHERE table_schema = %s
          AND table_type = 'BASE TABLE'
        ORDER BY table_name;
        """,
        (schema,),
    )
    return [row[0] for row in cursor.fetchall()]


def build_create_table_ddl(cursor: psycopg2.extensions.cursor, schema: str, table: str) -> str:
    """Build a CREATE TABLE IF NOT EXISTS statement from information_schema metadata."""
    cursor.execute(
        """
        SELECT
            column_name,
            data_type,
            udt_name,
            character_maximum_length,
            numeric_precision,
            numeric_scale,
            is_nullable,
            column_default
        FROM information_schema.columns
        WHERE table_schema = %s
          AND table_name = %s
        ORDER BY ordinal_position;
        """,
        (schema, table),
    )
    columns = cursor.fetchall()

    cursor.execute(
        """
        SELECT kcu.column_name
        FROM information_schema.table_constraints tc
        JOIN information_schema.key_column_usage kcu
          ON tc.constraint_name = kcu.constraint_name
         AND tc.table_schema = kcu.table_schema
        WHERE tc.constraint_type = 'PRIMARY KEY'
          AND tc.table_schema = %s
          AND tc.table_name = %s
        ORDER BY kcu.ordinal_position;
        """,
        (schema, table),
    )
    pk_columns = [row[0] for row in cursor.fetchall()]

    col_defs: list[str] = []
    for col_name, data_type, udt_name, char_len, num_prec, num_scale, is_nullable, col_default in columns:
        if data_type == "ARRAY":
            pg_type = f"{udt_name.lstrip('_')}[]"
        elif data_type == "USER-DEFINED":
            pg_type = udt_name
        elif data_type in ("character varying", "character") and char_len is not None:
            pg_type = f"{data_type}({char_len})"
        elif data_type == "numeric" and num_prec is not None:
            pg_type = f"numeric({num_prec}, {num_scale or 0})"
        else:
            pg_type = data_type

        parts = [quote_ident(col_name), pg_type]
        if col_default is not None:
            parts.append(f"DEFAULT {col_default}")
        if is_nullable == "NO":
            parts.append("NOT NULL")
        col_defs.append("    " + " ".join(parts))

    if pk_columns:
        pk_list = ", ".join(quote_ident(c) for c in pk_columns)
        col_defs.append(f"    PRIMARY KEY ({pk_list})")

    full_table = f"{quote_ident(schema)}.{quote_ident(table)}"
    body = ",\n".join(col_defs)
    return f"CREATE SCHEMA IF NOT EXISTS {quote_ident(schema)};\n\nCREATE TABLE IF NOT EXISTS {full_table} (\n{body}\n);\n"


def export_table_to_sql(
    conn: psycopg2.extensions.connection,
    schema: str,
    table: str,
    output_file: Path,
) -> int:
    """Export one table (DDL + INSERT statements) to a .sql file. Returns exported row count."""
    output_file.parent.mkdir(parents=True, exist_ok=True)
    full_table_str = f"{quote_ident(schema)}.{quote_ident(table)}"
    row_count = 0

    with conn.cursor() as meta_cur:
        ddl = build_create_table_ddl(meta_cur, schema, table)

    with output_file.open("w", encoding="utf-8") as f:
        f.write(f"-- Export of {schema}.{table}\n")
        f.write("BEGIN;\n\n")
        f.write(ddl)
        f.write("\n")

        with conn.cursor() as data_cur:
            query = sql.SQL("SELECT * FROM {}.{}").format(
                sql.Identifier(schema),
                sql.Identifier(table),
            )
            data_cur.execute(query)
            col_names = [desc[0] for desc in data_cur.description]
            cols_sql = ", ".join(quote_ident(c) for c in col_names)

            while True:
                rows = data_cur.fetchmany(BATCH_SIZE)
                if not rows:
                    break
                for row in rows:
                    values_sql = ", ".join(format_sql_value(val) for val in row)
                    f.write(f"INSERT INTO {full_table_str} ({cols_sql}) VALUES ({values_sql});\n")
                    row_count += 1

        f.write("\nCOMMIT;\n")

    return row_count


def main() -> None:
    """Connect to PostgreSQL and export all tables from the 3 hardcoded schemas."""
    db_config = load_db_config()

    with psycopg2.connect(**db_config) as conn:
        for schema in SCHEMAS:
            with conn.cursor() as cur:
                tables = get_tables_in_schema(cur, schema)

            if not tables:
                print(f"[WARN] Schema '{schema}' has no base tables (or does not exist).")
                continue

            print(f"[INFO] Schema '{schema}': found {len(tables)} table(s).")
            for table in tables:
                out_path = OUTPUT_DIR / schema / f"{table}.sql"
                rows = export_table_to_sql(conn, schema, table, out_path)
                print(f"  - Exported {schema}.{table} ({rows} rows) -> {out_path}")


if __name__ == "__main__":
    main()
