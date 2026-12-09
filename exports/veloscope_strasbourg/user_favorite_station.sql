-- Export of veloscope_strasbourg.user_favorite_station
BEGIN;

CREATE SCHEMA IF NOT EXISTS "veloscope_strasbourg";

CREATE TABLE IF NOT EXISTS "veloscope_strasbourg"."user_favorite_station" (
    "user_id" integer NOT NULL,
    "station_id" text NOT NULL,
    "created_at" timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    PRIMARY KEY ("user_id", "station_id")
);


COMMIT;
