BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "booking" (
    "id" bigserial PRIMARY KEY,
    "code" text NOT NULL,
    "patientFirstName" text NOT NULL,
    "hospital" text NOT NULL,
    "visitAt" timestamp without time zone NOT NULL,
    "helpNeeded" text NOT NULL,
    "note" text,
    "helperName" text,
    "status" text NOT NULL DEFAULT 'requested'::text,
    "createdAt" timestamp without time zone NOT NULL,
    "acceptedAt" timestamp without time zone,
    "reachedAt" timestamp without time zone,
    "inQueueAt" timestamp without time zone,
    "withDoctorAt" timestamp without time zone,
    "doneAt" timestamp without time zone,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "booking__code__unique_idx" ON "booking" USING btree ("code");
CREATE INDEX "booking_status_visit_idx" ON "booking" USING btree ("status", "visitAt");


--
-- MIGRATION VERSION FOR saathicare
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('saathicare', '20261226134402388-bookings', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261226134402388-bookings', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();


COMMIT;
