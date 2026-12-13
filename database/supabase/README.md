# Supabase migration files

The original schema is MySQL. For the PostgreSQL/Supabase database, run
`schema_postgres.sql` in the SQL Editor. It creates the 30 source tables,
converts MySQL column types, adds import-compatible columns for the supplied
export, and enables RLS on each table.

The combined CSV was split into one file per table under
`../imports/tables/`. Upload each file through Table Editor into the table with
the same name. The two-row `admin_archive_notice_state.csv` and the
seven-column `arena_answers.csv` fix the mismatched import shown in the
Supabase preview. Use **Upload CSV**, not **Paste text**.

The source export contains orphan references between some tables. The
foreign-key statements are in
`optional_foreign_keys_after_data_cleanup.sql`; do not run them until those
orphan rows are reconciled. The tables can be imported without those
constraints.

The supplied CSV export omits document binary contents, so document rows are
imported with empty `file_data`. It also contains a legacy `active_tab_hash`
column on `users`, which is retained in the PostgreSQL table. MySQL's automatic
`ON UPDATE` timestamp behavior is not recreated by PostgreSQL DDL; the app
would need triggers or explicit timestamp updates if it is later ported.

The export writes SQL nulls as the text `NULL`. In the per-table CSVs these
markers are converted to blank fields. `profiles.first_name` and
`profiles.last_name` are nullable in PostgreSQL to accept the source rows.

RLS is enabled with no client policies. This blocks Supabase client access
until access rules are added. The SQL creates the database structure and
imports, but does not port the PHP application from MySQL to Supabase.
