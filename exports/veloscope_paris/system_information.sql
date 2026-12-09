-- Export of veloscope_paris.system_information
BEGIN;

CREATE SCHEMA IF NOT EXISTS "veloscope_paris";

CREATE TABLE IF NOT EXISTS "veloscope_paris"."system_information" (
    "system_id" text NOT NULL,
    "language" text NOT NULL,
    "name" text NOT NULL,
    "url" text,
    "start_date" date,
    "phone_number" text,
    "email" text,
    "timezone" text NOT NULL,
    PRIMARY KEY ("system_id")
);

INSERT INTO "veloscope_paris"."system_information" ("system_id", "language", "name", "url", "start_date", "phone_number", "email", "timezone") VALUES ('dott-paris', 'en', 'Dott paris', NULL, NULL, NULL, NULL, 'Europe/Paris');

COMMIT;
