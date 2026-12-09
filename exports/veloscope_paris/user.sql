-- Export of veloscope_paris.user
BEGIN;

CREATE SCHEMA IF NOT EXISTS "veloscope_paris";

CREATE TABLE IF NOT EXISTS "veloscope_paris"."user" (
    "user_id" integer NOT NULL,
    "username" text NOT NULL,
    "password_hashed" text NOT NULL,
    "email" text NOT NULL,
    "role" text NOT NULL,
    "is_active" boolean DEFAULT true NOT NULL,
    "created_at" timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updated_at" timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "access_token" text,
    PRIMARY KEY ("user_id")
);

INSERT INTO "veloscope_paris"."user" ("user_id", "username", "password_hashed", "email", "role", "is_active", "created_at", "updated_at", "access_token") VALUES (2, 'user0', '6b86b273ff34fce19d6b804eff5a3f5747ada4eaa22f1d49c01e52ddb7875b4b', 'user0@gmail.com', 'USER', TRUE, '2026-12-07T21:18:41.999096+00:00', '2026-12-07T21:18:41.999096+00:00', NULL);
INSERT INTO "veloscope_paris"."user" ("user_id", "username", "password_hashed", "email", "role", "is_active", "created_at", "updated_at", "access_token") VALUES (1, 'admin', '6b86b273ff34fce19d6b804eff5a3f5747ada4eaa22f1d49c01e52ddb7875b4b', 'admin@gmail.com', 'ADMIN', TRUE, '2026-12-04T11:27:32.982008+00:00', '2026-12-07T21:18:57.491806+00:00', 'vls30_gkuj3UqjUEf7lwpZpGnR-gr8P11KziUVDkI_2DYeKz8');

COMMIT;
