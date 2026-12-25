BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "action_task" (
    "id" bigserial PRIMARY KEY,
    "roomId" bigint NOT NULL,
    "title" text NOT NULL,
    "status" text NOT NULL,
    "claimedById" bigint,
    "claimedByName" text,
    "claimedAt" timestamp without time zone,
    "completedAt" timestamp without time zone,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "action_task_room_idx" ON "action_task" USING btree ("roomId", "createdAt");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "incident_room" (
    "id" bigserial PRIMARY KEY,
    "code" text NOT NULL,
    "title" text NOT NULL DEFAULT 'Live Incident'::text,
    "severity" text NOT NULL,
    "peakSeverity" text NOT NULL,
    "status" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdByName" text NOT NULL,
    "resolvedAt" timestamp without time zone,
    "resolvedByName" text
);

-- Indexes
CREATE UNIQUE INDEX "incident_room__code__unique_idx" ON "incident_room" USING btree ("code");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "responder" (
    "id" bigserial PRIMARY KEY,
    "roomId" bigint NOT NULL,
    "displayName" text NOT NULL,
    "presence" text NOT NULL,
    "avatarColorHex" text NOT NULL,
    "joinedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "lastSeenAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "responder_room_name_idx" ON "responder" USING btree ("roomId", "displayName");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "timeline_event" (
    "id" bigserial PRIMARY KEY,
    "roomId" bigint NOT NULL,
    "eventType" text NOT NULL,
    "actorName" text NOT NULL,
    "summary" text NOT NULL,
    "previousValue" text,
    "newValue" text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "timeline_event_room_time_idx" ON "timeline_event" USING btree ("roomId", "createdAt");

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "action_task"
    ADD CONSTRAINT "action_task_fk_0"
    FOREIGN KEY("roomId")
    REFERENCES "incident_room"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "action_task"
    ADD CONSTRAINT "action_task_fk_1"
    FOREIGN KEY("claimedById")
    REFERENCES "responder"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "responder"
    ADD CONSTRAINT "responder_fk_0"
    FOREIGN KEY("roomId")
    REFERENCES "incident_room"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "timeline_event"
    ADD CONSTRAINT "timeline_event_fk_0"
    FOREIGN KEY("roomId")
    REFERENCES "incident_room"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR pulseboard
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('pulseboard', '20261222174938137-pulseboard-mvp', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261222174938137-pulseboard-mvp', "timestamp" = now();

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
