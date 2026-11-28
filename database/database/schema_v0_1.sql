
-- The City Between Destinations
-- Database schema v0.1

-- Enable spatial database functionality
CREATE EXTENSION IF NOT EXISTS postgis;

-- Enable UUID generation
CREATE EXTENSION IF NOT EXISTS pgcrypto;
-- =========================================
-- 1. CITIES
-- =========================================

CREATE TABLE cities (
    city_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    city_name VARCHAR(150) NOT NULL,
    country VARCHAR(100) NOT NULL,
    timezone VARCHAR(100) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
-- =========================================
-- 2. PARTICIPANTS
-- =========================================

CREATE TABLE participants (
    participant_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    consent_status VARCHAR(30) NOT NULL,
    participation_type VARCHAR(50),
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    CONSTRAINT valid_consent_status
        CHECK (consent_status IN (
            'pending',
            'granted',
            'withdrawn'
        ))
);
-- =========================================
-- 3. OBSERVATION DAYS
-- =========================================

CREATE TABLE observation_days (
    observation_day_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    participant_id UUID NOT NULL REFERENCES participants(participant_id),
    observation_date DATE NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    CONSTRAINT unique_participant_observation_day
        UNIQUE (participant_id, observation_date)
);
-- =========================================
-- 4. DESTINATIONS
-- =========================================

CREATE TABLE destinations (
    destination_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    destination_name VARCHAR(200) NOT NULL,
    category VARCHAR(100),
    latitude DOUBLE PRECISION,
    longitude DOUBLE PRECISION,
    source VARCHAR(100),
    source_date DATE,
    verification_status VARCHAR(30) DEFAULT 'unverified',
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    CONSTRAINT valid_verification_status
        CHECK (verification_status IN (
            'unverified',
            'verified',
            'rejected'
        )),

    CONSTRAINT valid_destination_coordinates
        CHECK (
            (latitude IS NULL AND longitude IS NULL)
            OR
            (latitude BETWEEN -90 AND 90
             AND longitude BETWEEN -180 AND 180)
        )
);
