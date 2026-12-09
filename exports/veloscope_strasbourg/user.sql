-- Export of veloscope_strasbourg.user
BEGIN;

CREATE SCHEMA IF NOT EXISTS "veloscope_strasbourg";

CREATE TABLE IF NOT EXISTS "veloscope_strasbourg"."user" (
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

INSERT INTO "veloscope_strasbourg"."user" ("user_id", "username", "password_hashed", "email", "role", "is_active", "created_at", "updated_at", "access_token") VALUES (2, 'user0', '6b86b273ff34fce19d6b804eff5a3f5747ada4eaa22f1d49c01e52ddb7875b4b', 'user0@gmail.com', 'USER', TRUE, '2026-11-22T23:51:03.723031+00:00', '2026-11-22T23:51:03.723031+00:00', NULL);
INSERT INTO "veloscope_strasbourg"."user" ("user_id", "username", "password_hashed", "email", "role", "is_active", "created_at", "updated_at", "access_token") VALUES (1, 'admin', '6b86b273ff34fce19d6b804eff5a3f5747ada4eaa22f1d49c01e52ddb7875b4b', 'admin@gmail.com', 'ADMIN', TRUE, '2026-11-22T23:51:03.723031+00:00', '2026-12-09T13:56:11.198857+00:00', 'vls30__Xbkvs99dOOvmLWQ8lveB77OF2lKSeOwFz16P_LjEr0');
INSERT INTO "veloscope_strasbourg"."user" ("user_id", "username", "password_hashed", "email", "role", "is_active", "created_at", "updated_at", "access_token") VALUES (4, 'a2', 'ca978112ca1bbdcafac231b39a23dc4da786eff8147c4e72b9807785afee48bb', 'a@a.com', 'USER', TRUE, '2026-12-09T13:55:14.938009+00:00', '2026-12-09T13:57:01.521258+00:00', NULL);

COMMIT;
