-- Export of veloscope_paris.user_favorite_station
BEGIN;

CREATE SCHEMA IF NOT EXISTS "veloscope_paris";

CREATE TABLE IF NOT EXISTS "veloscope_paris"."user_favorite_station" (
    "user_id" integer NOT NULL,
    "station_id" text NOT NULL,
    "created_at" timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    PRIMARY KEY ("user_id", "station_id")
);

INSERT INTO "veloscope_paris"."user_favorite_station" ("user_id", "station_id", "created_at") VALUES (1, '00034ed8-b2f7-495d-8e62-daa8104d9f1c', '2026-12-07T21:35:48.167923+00:00');
INSERT INTO "veloscope_paris"."user_favorite_station" ("user_id", "station_id", "created_at") VALUES (1, '0020b121-60f5-4f10-8d61-f1fcaf22c414', '2026-12-07T21:36:07.283483+00:00');

COMMIT;
