-- Optional: apply only after importing and reconciling all table CSVs.
-- The supplied export has orphan references, so this script currently fails
-- until those rows are reconciled or the corresponding constraints are removed.

ALTER TABLE public.profiles ADD CONSTRAINT profiles_fk_1 FOREIGN KEY (user_id) REFERENCES public.users (id) ON DELETE CASCADE;
ALTER TABLE public.user_active_tabs ADD CONSTRAINT user_active_tabs_fk_2 FOREIGN KEY (user_id) REFERENCES public.users (id) ON DELETE CASCADE;
ALTER TABLE public.password_reset_tokens ADD CONSTRAINT password_reset_tokens_fk_3 FOREIGN KEY (user_id) REFERENCES public.users (id) ON DELETE CASCADE;
ALTER TABLE public.decks ADD CONSTRAINT decks_fk_4 FOREIGN KEY (user_id) REFERENCES public.users (id) ON DELETE CASCADE;
ALTER TABLE public.cards ADD CONSTRAINT cards_fk_5 FOREIGN KEY (deck_id) REFERENCES public.decks (id) ON DELETE CASCADE;
ALTER TABLE public.card_options ADD CONSTRAINT card_options_fk_6 FOREIGN KEY (card_id) REFERENCES public.cards (id) ON DELETE CASCADE;
ALTER TABLE public.documents ADD CONSTRAINT documents_fk_7 FOREIGN KEY (user_id) REFERENCES public.users (id) ON DELETE CASCADE;
ALTER TABLE public.documents ADD CONSTRAINT documents_fk_8 FOREIGN KEY (deck_id) REFERENCES public.decks (id) ON DELETE CASCADE;
ALTER TABLE public.highlights ADD CONSTRAINT highlights_fk_9 FOREIGN KEY (document_id) REFERENCES public.documents (id) ON DELETE CASCADE;
ALTER TABLE public.highlights ADD CONSTRAINT highlights_fk_10 FOREIGN KEY (card_id) REFERENCES public.cards (id) ON DELETE SET NULL;
ALTER TABLE public.bombcard_progress ADD CONSTRAINT bombcard_progress_fk_11 FOREIGN KEY (user_id) REFERENCES public.users (id) ON DELETE CASCADE;
ALTER TABLE public.bombcard_progress ADD CONSTRAINT bombcard_progress_fk_12 FOREIGN KEY (bombcard_id) REFERENCES public.cards (id) ON DELETE CASCADE;
ALTER TABLE public.bombcard_reviews ADD CONSTRAINT bombcard_reviews_fk_13 FOREIGN KEY (user_id) REFERENCES public.users (id) ON DELETE CASCADE;
ALTER TABLE public.study_activity ADD CONSTRAINT study_activity_fk_14 FOREIGN KEY (user_id) REFERENCES public.users (id) ON DELETE CASCADE;
ALTER TABLE public.study_activity ADD CONSTRAINT study_activity_fk_15 FOREIGN KEY (deck_id) REFERENCES public.decks (id) ON DELETE SET NULL;
ALTER TABLE public.arena_sessions ADD CONSTRAINT arena_sessions_fk_16 FOREIGN KEY (user_id) REFERENCES public.users (id) ON DELETE CASCADE;
ALTER TABLE public.arena_sessions ADD CONSTRAINT arena_sessions_fk_17 FOREIGN KEY (deck_id) REFERENCES public.decks (id) ON DELETE SET NULL;
ALTER TABLE public.arena_questions ADD CONSTRAINT arena_questions_fk_18 FOREIGN KEY (session_id) REFERENCES public.arena_sessions (id) ON DELETE CASCADE;
ALTER TABLE public.arena_questions ADD CONSTRAINT arena_questions_fk_19 FOREIGN KEY (card_id) REFERENCES public.cards (id) ON DELETE SET NULL;
ALTER TABLE public.arena_answers ADD CONSTRAINT arena_answers_fk_20 FOREIGN KEY (session_id,position) REFERENCES public.arena_questions (session_id,position) ON DELETE CASCADE;
ALTER TABLE public.deck_reports ADD CONSTRAINT deck_reports_fk_21 FOREIGN KEY (deck_id) REFERENCES public.decks (id) ON DELETE CASCADE;
ALTER TABLE public.deck_reports ADD CONSTRAINT deck_reports_fk_22 FOREIGN KEY (flagged_by_user_id) REFERENCES public.users (id) ON DELETE SET NULL;
ALTER TABLE public.deck_reports ADD CONSTRAINT deck_reports_fk_23 FOREIGN KEY (reviewed_by_user_id) REFERENCES public.users (id) ON DELETE SET NULL;
ALTER TABLE public.user_notifications ADD CONSTRAINT user_notifications_fk_24 FOREIGN KEY (user_id) REFERENCES public.users (id) ON DELETE CASCADE;
ALTER TABLE public.user_notifications ADD CONSTRAINT user_notifications_fk_25 FOREIGN KEY (deck_id) REFERENCES public.decks (id) ON DELETE SET NULL;
ALTER TABLE public.admin_archive_notice_state ADD CONSTRAINT admin_archive_notice_state_fk_26 FOREIGN KEY (user_id) REFERENCES public.users (id) ON DELETE CASCADE;
ALTER TABLE public.user_achievements ADD CONSTRAINT user_achievements_fk_27 FOREIGN KEY (user_id) REFERENCES public.users (id) ON DELETE CASCADE;
ALTER TABLE public.security_events ADD CONSTRAINT security_events_fk_28 FOREIGN KEY (actor_user_id) REFERENCES public.users (id) ON DELETE SET NULL;
ALTER TABLE public.security_events ADD CONSTRAINT security_events_fk_29 FOREIGN KEY (target_user_id) REFERENCES public.users (id) ON DELETE SET NULL;
ALTER TABLE public.system_settings ADD CONSTRAINT system_settings_fk_30 FOREIGN KEY (updated_by_user_id) REFERENCES public.users (id) ON DELETE SET NULL;
ALTER TABLE public.deck_shares ADD CONSTRAINT deck_shares_fk_31 FOREIGN KEY (deck_id) REFERENCES public.decks (id) ON DELETE CASCADE;
ALTER TABLE public.document_pages ADD CONSTRAINT document_pages_fk_32 FOREIGN KEY (document_id) REFERENCES public.documents (id) ON DELETE CASCADE;
ALTER TABLE public.document_notes ADD CONSTRAINT document_notes_fk_33 FOREIGN KEY (document_id) REFERENCES public.documents (id) ON DELETE CASCADE;
ALTER TABLE public.document_notes ADD CONSTRAINT document_notes_fk_34 FOREIGN KEY (user_id) REFERENCES public.users (id) ON DELETE CASCADE;
ALTER TABLE public.document_notes ADD CONSTRAINT document_notes_fk_35 FOREIGN KEY (annotation_id) REFERENCES public.highlights (id) ON DELETE SET NULL;
ALTER TABLE public.study_decks ADD CONSTRAINT study_decks_fk_36 FOREIGN KEY (user_id) REFERENCES public.users (id) ON DELETE CASCADE;
ALTER TABLE public.study_decks ADD CONSTRAINT study_decks_fk_37 FOREIGN KEY (document_id) REFERENCES public.documents (id) ON DELETE SET NULL;
ALTER TABLE public.study_flashcards ADD CONSTRAINT study_flashcards_fk_38 FOREIGN KEY (deck_id) REFERENCES public.study_decks (id) ON DELETE CASCADE;
ALTER TABLE public.study_flashcards ADD CONSTRAINT study_flashcards_fk_39 FOREIGN KEY (source_document_id) REFERENCES public.documents (id) ON DELETE SET NULL;
ALTER TABLE public.flashcard_tags ADD CONSTRAINT flashcard_tags_fk_40 FOREIGN KEY (flashcard_id) REFERENCES public.study_flashcards (id) ON DELETE CASCADE;
ALTER TABLE public.flashcard_review_progress ADD CONSTRAINT flashcard_review_progress_fk_41 FOREIGN KEY (user_id) REFERENCES public.users (id) ON DELETE CASCADE;
ALTER TABLE public.flashcard_review_progress ADD CONSTRAINT flashcard_review_progress_fk_42 FOREIGN KEY (flashcard_id) REFERENCES public.study_flashcards (id) ON DELETE CASCADE;
