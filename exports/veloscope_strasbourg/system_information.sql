-- Export of veloscope_strasbourg.system_information
BEGIN;

CREATE SCHEMA IF NOT EXISTS "veloscope_strasbourg";

CREATE TABLE IF NOT EXISTS "veloscope_strasbourg"."system_information" (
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

INSERT INTO "veloscope_strasbourg"."system_information" ("system_id", "language", "name", "url", "start_date", "phone_number", "email", "timezone") VALUES ('nextbike_ae', 'fr', 'Vélhop - Strasbourg', 'https://vls.velhop.strasbourg.eu/', NULL, '+33 367 70 70 70', 'contact@velhop.strasbourg.eu', 'Europe/Berlin');

COMMIT;
