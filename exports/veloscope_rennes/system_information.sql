-- Export of veloscope_rennes.system_information
BEGIN;

CREATE SCHEMA IF NOT EXISTS "veloscope_rennes";

CREATE TABLE IF NOT EXISTS "veloscope_rennes"."system_information" (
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

INSERT INTO "veloscope_rennes"."system_information" ("system_id", "language", "name", "url", "start_date", "phone_number", "email", "timezone") VALUES ('le_velo_star', 'fr', 'LE vélo STAR', 'https://www.star.fr/le-velo/nos-offres/vls/', NULL, '09 70 821 800', 'contact@levelostar.fr', 'Europe/Paris');

COMMIT;
