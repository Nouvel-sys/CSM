-- PostgreSQL table definitions for the CSV files in ../imports/csv/.
-- Apply this in the Supabase SQL Editor before importing the CSV files.
-- Foreign keys to users and arena_questions are intentionally deferred until
-- those referenced tables have also been migrated to PostgreSQL.

CREATE TABLE IF NOT EXISTS public.arena_answers (
    id char(32) PRIMARY KEY,
    session_id char(32) NOT NULL,
    position integer NOT NULL,
    result text NOT NULL CHECK (result IN ('correct', 'wrong', 'timeout')),
    adjustment_seconds integer NOT NULL,
    remaining_ms bigint NOT NULL,
    submitted_at timestamp(3) without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT arena_answers_session_position_key UNIQUE (session_id, position)
);

-- Also repairs the six-column table from the earlier import attempt.
ALTER TABLE public.arena_answers
    ADD COLUMN IF NOT EXISTS submitted_at timestamp(3) without time zone;

CREATE TABLE IF NOT EXISTS public.admin_archive_notice_state (
    user_id char(32) PRIMARY KEY,
    last_inactive_checked_at timestamp(3) without time zone NOT NULL DEFAULT '1970-01-01 00:00:00',
    last_security_cutoff_id bigint NOT NULL DEFAULT 0,
    pending_inactive_users integer NOT NULL DEFAULT 0,
    pending_security_events integer NOT NULL DEFAULT 0,
    updated_at timestamp(3) without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);
