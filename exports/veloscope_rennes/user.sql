-- Export of veloscope_rennes.user
BEGIN;

CREATE SCHEMA IF NOT EXISTS "veloscope_rennes";

CREATE TABLE IF NOT EXISTS "veloscope_rennes"."user" (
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

INSERT INTO "veloscope_rennes"."user" ("user_id", "username", "password_hashed", "email", "role", "is_active", "created_at", "updated_at", "access_token") VALUES (2, 'user0', '6b86b273ff34fce19d6b804eff5a3f5747ada4eaa22f1d49c01e52ddb7875b4b', 'user0@gmail.com', 'USER', TRUE, '2026-11-22T23:49:01.480682+00:00', '2026-11-22T23:49:01.480682+00:00', NULL);
INSERT INTO "veloscope_rennes"."user" ("user_id", "username", "password_hashed", "email", "role", "is_active", "created_at", "updated_at", "access_token") VALUES (1, 'admin', '6b86b273ff34fce19d6b804eff5a3f5747ada4eaa22f1d49c01e52ddb7875b4b', 'admin@gmail.com', 'ADMIN', TRUE, '2026-11-18T21:32:06.361255+00:00', '2026-12-01T20:40:36.365962+00:00', 'vls30_vKKbNEo7iILOe9cC-f7OCUwlLr03g2pKhhp1DSuc1Lg');

COMMIT;
