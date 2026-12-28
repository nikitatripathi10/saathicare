BEGIN;

--
-- ACTION ALTER TABLE
--
ALTER TABLE "booking" ADD COLUMN "category" text NOT NULL DEFAULT 'hospital'::text;
ALTER TABLE "booking" ADD COLUMN "urgency" text NOT NULL DEFAULT 'standard'::text;
ALTER TABLE "booking" ADD COLUMN "estimatedMinutes" bigint;
ALTER TABLE "booking" ADD COLUMN "rating" bigint;
ALTER TABLE "booking" ADD COLUMN "reviewComment" text;
ALTER TABLE "booking" ADD COLUMN "ratedAt" timestamp without time zone;
ALTER TABLE "booking" ADD COLUMN "cancelledAt" timestamp without time zone;
ALTER TABLE "booking" ADD COLUMN "cancelReason" text;
ALTER TABLE "booking" ADD COLUMN "sosTriggered" boolean NOT NULL DEFAULT false;
ALTER TABLE "booking" ADD COLUMN "sosNote" text;
ALTER TABLE "booking" ADD COLUMN "sosTriggeredAt" timestamp without time zone;
ALTER TABLE "booking" ADD COLUMN "sosResolvedAt" timestamp without time zone;
CREATE INDEX "booking_category_status_idx" ON "booking" USING btree ("category", "status");
--
-- ACTION CREATE TABLE
--
CREATE TABLE "companion" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "city" text NOT NULL,
    "specialty" text NOT NULL DEFAULT 'hospital'::text,
    "languages" text NOT NULL,
    "bio" text NOT NULL,
    "verified" boolean NOT NULL DEFAULT false,
    "active" boolean NOT NULL DEFAULT true,
    "completedVisits" bigint NOT NULL DEFAULT 0,
    "ratingSum" bigint NOT NULL DEFAULT 0,
    "ratingCount" bigint NOT NULL DEFAULT 0,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "companion_verified_active_idx" ON "companion" USING btree ("verified", "active");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "visit_update" (
    "id" bigserial PRIMARY KEY,
    "bookingId" bigint NOT NULL,
    "senderRole" text NOT NULL,
    "senderName" text NOT NULL,
    "message" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "visit_update_booking_idx" ON "visit_update" USING btree ("bookingId", "createdAt");


--
-- MIGRATION VERSION FOR saathicare
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('saathicare', '20261228103820179-platform-v2', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261228103820179-platform-v2', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();


COMMIT;
