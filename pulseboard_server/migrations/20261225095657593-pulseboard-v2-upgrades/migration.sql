BEGIN;

--
-- ACTION ALTER TABLE
--
ALTER TABLE "action_task" ADD COLUMN "backupRequested" boolean NOT NULL DEFAULT false;
ALTER TABLE "action_task" ADD COLUMN "backupRequestedAt" timestamp without time zone;

--
-- MIGRATION VERSION FOR pulseboard
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('pulseboard', '20261225095657593-pulseboard-v2-upgrades', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261225095657593-pulseboard-v2-upgrades', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_idp
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_idp', '20261125164232178', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261125164232178', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_core
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_core', '20261016112140362', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112140362', "timestamp" = now();


COMMIT;
