-- ============================================================================
-- found-it (FI) by 404 Not Found
-- File: found-it-specs/db-schema/v1.0.0.sql
-- Target: Supabase PostgreSQL (100% Idempotent MVP Schema)
--
-- Conventions (per found-it-specs/db-design-choices.md):
--   1. Server-only `id` (BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY) is
--      used strictly for internal indexing.
--   2. Local and server DBs use `*_uuid` (UUID) for all foreign keys.
--   3. Enforces Required Solution Layers: location fuzzing, retention limits
--      (expires_at), no per-user trails (detachable reporter_uuid), k >= 5
--      aggregation thresholds, explicit data-resale consent (default FALSE),
--      and strike-based moderation with zero monetary/reputation columns.
--   4. Versioning:
--      - Forward migrations bump PATCH: v1.0.0 --> v1.0.1 --> v1.0.2
--      - Full SQL snapshots bump MINOR: v1.0.0 --> v1.1.0 --> v1.2.0
-- ============================================================================

BEGIN;

-- ----------------------------------------------------------------------------
-- 1. EXTENSIONS
-- ----------------------------------------------------------------------------
CREATE EXTENSION IF NOT EXISTS "pgcrypto";

-- ----------------------------------------------------------------------------
-- 2. IDEMPOTENT ENUM TYPES
-- ----------------------------------------------------------------------------
DO $$
BEGIN
    CREATE TYPE public.user_role_type AS ENUM (
        'A_SYSTEM_ADMIN',
        'B_ADMIN',
        'C_MODERATOR',
        'D_CONTRIBUTOR',
        'E_GUEST'
    );
EXCEPTION
    WHEN duplicate_object THEN NULL;
END $$;

DO $$
BEGIN
    CREATE TYPE public.post_type AS ENUM (
        'LOST',
        'FOUND',
        'SIGHTING'
    );
EXCEPTION
    WHEN duplicate_object THEN NULL;
END $$;

DO $$
BEGIN
    CREATE TYPE public.post_status_type AS ENUM (
        'ACTIVE',
        'QUARANTINED',
        'RESOLVED',
        'EXPIRED',
        'REMOVED'
    );
EXCEPTION
    WHEN duplicate_object THEN NULL;
END $$;

DO $$
BEGIN
    CREATE TYPE public.claim_status_type AS ENUM (
        'PENDING',
        'VERIFIED',
        'REJECTED',
        'CANCELLED'
    );
EXCEPTION
    WHEN duplicate_object THEN NULL;
END $$;

DO $$
BEGIN
    CREATE TYPE public.flag_status_type AS ENUM (
        'PENDING',
        'CONFIRMED_HIT',
        'DISMISSED'
    );
EXCEPTION
    WHEN duplicate_object THEN NULL;
END $$;

-- ----------------------------------------------------------------------------
-- 3. CORE TABLES (Dual-Key: `id` for server indexing, `*_uuid` for all FKs)
-- ----------------------------------------------------------------------------

-- 3.1 Users (Levels A through D; Level E Guests browse unauthenticated)
CREATE TABLE IF NOT EXISTS public.users (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    user_uuid UUID NOT NULL UNIQUE DEFAULT gen_random_uuid(),
    google_sub TEXT UNIQUE,
    email TEXT NOT NULL UNIQUE,
    display_name TEXT NOT NULL,
    avatar_url TEXT,
    user_role public.user_role_type NOT NULL DEFAULT 'D_CONTRIBUTOR',
    guideline_strikes INTEGER NOT NULL DEFAULT 0 CHECK (guideline_strikes >= 0),
    is_posting_restricted BOOLEAN NOT NULL DEFAULT FALSE,
    data_resale_consent BOOLEAN NOT NULL DEFAULT FALSE,
    consent_updated_at TIMESTAMPTZ,
    privacy_policy_accepted_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    deleted_at TIMESTAMPTZ
);

-- 3.2 Campus & Local Community Zones (Approximate regions for location protection)
CREATE TABLE IF NOT EXISTS public.campus_zones (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    zone_uuid UUID NOT NULL UNIQUE DEFAULT gen_random_uuid(),
    zone_code TEXT NOT NULL UNIQUE,
    zone_name TEXT NOT NULL,
    fuzzed_center_lat NUMERIC(7, 4) NOT NULL,
    fuzzed_center_lng NUMERIC(7, 4) NOT NULL,
    fuzz_radius_meters INTEGER NOT NULL DEFAULT 150 CHECK (fuzz_radius_meters BETWEEN 50 AND 1000),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_by_uuid UUID REFERENCES public.users(user_uuid) ON DELETE SET NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- 3.3 Item & Sighting Categories
CREATE TABLE IF NOT EXISTS public.item_categories (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    category_uuid UUID NOT NULL UNIQUE DEFAULT gen_random_uuid(),
    category_slug TEXT NOT NULL UNIQUE,
    category_name TEXT NOT NULL,
    description TEXT,
    default_ttl_hours INTEGER NOT NULL DEFAULT 336 CHECK (default_ttl_hours BETWEEN 1 AND 720),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_by_uuid UUID REFERENCES public.users(user_uuid) ON DELETE SET NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- 3.4 Item & Sighting Posts (Location-fuzzed, time-limited, detachable reporter_uuid)
CREATE TABLE IF NOT EXISTS public.item_posts (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    post_uuid UUID NOT NULL UNIQUE DEFAULT gen_random_uuid(),
    reporter_uuid UUID REFERENCES public.users(user_uuid) ON DELETE SET NULL,
    category_uuid UUID NOT NULL REFERENCES public.item_categories(category_uuid) ON DELETE RESTRICT,
    zone_uuid UUID NOT NULL REFERENCES public.campus_zones(zone_uuid) ON DELETE RESTRICT,
    post_type public.post_type NOT NULL,
    title TEXT NOT NULL CHECK (char_length(title) BETWEEN 3 AND 140),
    public_summary TEXT NOT NULL CHECK (char_length(public_summary) BETWEEN 3 AND 280),
    detailed_description TEXT NOT NULL,
    photo_url TEXT,
    exif_stripped BOOLEAN NOT NULL DEFAULT TRUE CHECK (exif_stripped = TRUE),
    fuzzed_lat NUMERIC(7, 3) NOT NULL,
    fuzzed_lng NUMERIC(7, 3) NOT NULL,
    location_hint TEXT,
    verification_prompt TEXT,
    dropoff_desk_label TEXT,
    still_there_count INTEGER NOT NULL DEFAULT 0 CHECK (still_there_count >= 0),
    last_confirmed_at TIMESTAMPTZ,
    flag_count INTEGER NOT NULL DEFAULT 0 CHECK (flag_count >= 0),
    post_status public.post_status_type NOT NULL DEFAULT 'ACTIVE',
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    expires_at TIMESTAMPTZ NOT NULL,
    resolved_at TIMESTAMPTZ,
    anonymized_at TIMESTAMPTZ,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT chk_item_posts_retention_window CHECK (expires_at > created_at)
);

-- 3.5 Sighting Confirmations ("Still There" community verification)
CREATE TABLE IF NOT EXISTS public.sighting_confirmations (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    confirmation_uuid UUID NOT NULL UNIQUE DEFAULT gen_random_uuid(),
    post_uuid UUID NOT NULL REFERENCES public.item_posts(post_uuid) ON DELETE CASCADE,
    confirmer_uuid UUID REFERENCES public.users(user_uuid) ON DELETE SET NULL,
    confirmation_note TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    expires_at TIMESTAMPTZ NOT NULL,
    CONSTRAINT uq_sighting_confirmation_per_user UNIQUE (post_uuid, confirmer_uuid)
);

-- 3.6 Item Claims & Handover Resolutions (Anti-fraud verification, zero financial rewards)
CREATE TABLE IF NOT EXISTS public.item_claims (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    claim_uuid UUID NOT NULL UNIQUE DEFAULT gen_random_uuid(),
    post_uuid UUID NOT NULL REFERENCES public.item_posts(post_uuid) ON DELETE CASCADE,
    claimant_uuid UUID REFERENCES public.users(user_uuid) ON DELETE SET NULL,
    reviewed_by_uuid UUID REFERENCES public.users(user_uuid) ON DELETE SET NULL,
    verification_answer TEXT NOT NULL,
    handover_notes TEXT,
    claim_status public.claim_status_type NOT NULL DEFAULT 'PENDING',
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    resolved_at TIMESTAMPTZ,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- 3.7 Moderation Flags & Community-Guideline Hits
CREATE TABLE IF NOT EXISTS public.moderation_flags (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    flag_uuid UUID NOT NULL UNIQUE DEFAULT gen_random_uuid(),
    post_uuid UUID NOT NULL REFERENCES public.item_posts(post_uuid) ON DELETE CASCADE,
    flagger_uuid UUID REFERENCES public.users(user_uuid) ON DELETE SET NULL,
    moderator_uuid UUID REFERENCES public.users(user_uuid) ON DELETE SET NULL,
    reason_code TEXT NOT NULL CHECK (
        reason_code IN (
            'PRIVACY_EXPOSURE',
            'REWARD_OR_FINANCIAL_BAIT',
            'SPAM_OR_FAKE',
            'HARASSMENT_OR_ABUSE',
            'INACCURATE_PIN'
        )
    ),
    flag_details TEXT,
    flag_status public.flag_status_type NOT NULL DEFAULT 'PENDING',
    guideline_explanation TEXT,
    hit_applied BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    reviewed_at TIMESTAMPTZ,
    CONSTRAINT uq_moderation_flag_per_user UNIQUE (post_uuid, flagger_uuid)
);

-- 3.8 System Configurations (Level A System Admin & Level B Admin)
CREATE TABLE IF NOT EXISTS public.system_configs (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    config_uuid UUID NOT NULL UNIQUE DEFAULT gen_random_uuid(),
    config_key TEXT NOT NULL UNIQUE,
    config_value JSONB NOT NULL,
    description TEXT,
    min_role_to_modify public.user_role_type NOT NULL DEFAULT 'A_SYSTEM_ADMIN',
    updated_by_uuid UUID REFERENCES public.users(user_uuid) ON DELETE SET NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- 3.9 Server Backup & Retention Purge Audit Logs (Level A System Admin)
CREATE TABLE IF NOT EXISTS public.backup_audit_logs (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    backup_uuid UUID NOT NULL UNIQUE DEFAULT gen_random_uuid(),
    triggered_by_uuid UUID REFERENCES public.users(user_uuid) ON DELETE SET NULL,
    operation_type TEXT NOT NULL CHECK (
        operation_type IN ('DB_BACKUP', 'RETENTION_PURGE', 'CONFIG_OVERRIDE')
    ),
    operation_status TEXT NOT NULL CHECK (
        operation_status IN ('STARTED', 'COMPLETED', 'FAILED')
    ),
    records_affected INTEGER NOT NULL DEFAULT 0 CHECK (records_affected >= 0),
    artifact_reference TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    completed_at TIMESTAMPTZ
);

-- ----------------------------------------------------------------------------
-- 4. INDEXES (Optimized for hot hyperlocal feed queries & *_uuid foreign keys)
-- ----------------------------------------------------------------------------
CREATE INDEX IF NOT EXISTS idx_users_role ON public.users(user_role);
CREATE INDEX IF NOT EXISTS idx_item_posts_active_feed
    ON public.item_posts(post_status, expires_at, zone_uuid, category_uuid, post_type);
CREATE INDEX IF NOT EXISTS idx_item_posts_fuzzed_coords
    ON public.item_posts(fuzzed_lat, fuzzed_lng);
CREATE INDEX IF NOT EXISTS idx_item_posts_reporter_uuid
    ON public.item_posts(reporter_uuid);
CREATE INDEX IF NOT EXISTS idx_sighting_confirmations_post_uuid
    ON public.sighting_confirmations(post_uuid);
CREATE INDEX IF NOT EXISTS idx_item_claims_post_uuid
    ON public.item_claims(post_uuid, claim_status);
CREATE INDEX IF NOT EXISTS idx_moderation_flags_queue
    ON public.moderation_flags(flag_status, post_uuid);

-- ----------------------------------------------------------------------------
-- 5. PRIVACY, RETENTION & MODERATION FUNCTIONS AND TRIGGERS
-- ----------------------------------------------------------------------------

-- 5.1 Coordinate Fuzzing & Mandatory TTL Clamping Trigger Function
CREATE OR REPLACE FUNCTION public.fn_enforce_post_privacy_and_ttl()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
DECLARE
    v_default_interval INTERVAL;
    v_max_interval INTERVAL := INTERVAL '30 days';
BEGIN
    -- Snap coordinates to 3 decimal places (~110m grid cell) to enforce location protection
    NEW.fuzzed_lat := ROUND(NEW.fuzzed_lat::NUMERIC, 3);
    NEW.fuzzed_lng := ROUND(NEW.fuzzed_lng::NUMERIC, 3);
    NEW.exif_stripped := TRUE;

    IF NEW.created_at IS NULL THEN
        NEW.created_at := now();
    END IF;

    -- Default TTL by post type: 24 hours for SIGHTING, 14 days for LOST / FOUND
    IF NEW.post_type = 'SIGHTING' THEN
        v_default_interval := INTERVAL '24 hours';
    ELSE
        v_default_interval := INTERVAL '14 days';
    END IF;

    IF NEW.expires_at IS NULL OR NEW.expires_at <= NEW.created_at THEN
        NEW.expires_at := NEW.created_at + v_default_interval;
    ELSIF NEW.expires_at > (NEW.created_at + v_max_interval) THEN
        NEW.expires_at := NEW.created_at + v_max_interval;
    END IF;

    NEW.updated_at := now();
    RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS trg_enforce_post_privacy_and_ttl ON public.item_posts;
CREATE TRIGGER trg_enforce_post_privacy_and_ttl
BEFORE INSERT OR UPDATE ON public.item_posts
FOR EACH ROW
EXECUTE FUNCTION public.fn_enforce_post_privacy_and_ttl();

-- 5.2 Sighting Confirmation ("Still There") Counter Update
CREATE OR REPLACE FUNCTION public.fn_record_sighting_confirmation()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
    UPDATE public.item_posts
    SET still_there_count = still_there_count + 1,
        last_confirmed_at = NEW.created_at,
        updated_at = now()
    WHERE post_uuid = NEW.post_uuid
      AND post_status = 'ACTIVE'
      AND expires_at > now();
    RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS trg_record_sighting_confirmation ON public.sighting_confirmations;
CREATE TRIGGER trg_record_sighting_confirmation
AFTER INSERT ON public.sighting_confirmations
FOR EACH ROW
EXECUTE FUNCTION public.fn_record_sighting_confirmation();

-- 5.3 Flag Quarantine (3 Flags) & Moderator Guideline-Hit Enforcement (3 Strikes)
CREATE OR REPLACE FUNCTION public.fn_handle_moderation_flag_and_strikes()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
DECLARE
    v_author_uuid UUID;
    v_total_flags INTEGER;
BEGIN
    IF TG_OP = 'INSERT' THEN
        UPDATE public.item_posts
        SET flag_count = flag_count + 1,
            post_status = CASE
                WHEN (flag_count + 1) >= 3 AND post_status = 'ACTIVE' THEN 'QUARANTINED'::public.post_status_type
                ELSE post_status
            END,
            updated_at = now()
        WHERE post_uuid = NEW.post_uuid
        RETURNING flag_count INTO v_total_flags;
    ELSIF TG_OP = 'UPDATE' THEN
        IF NEW.flag_status = 'CONFIRMED_HIT' AND NEW.hit_applied = TRUE AND OLD.hit_applied = FALSE THEN
            UPDATE public.item_posts
            SET post_status = 'REMOVED',
                updated_at = now()
            WHERE post_uuid = NEW.post_uuid
            RETURNING reporter_uuid INTO v_author_uuid;

            IF v_author_uuid IS NOT NULL THEN
                UPDATE public.users
                SET guideline_strikes = guideline_strikes + 1,
                    is_posting_restricted = CASE
                        WHEN (guideline_strikes + 1) >= 3 THEN TRUE
                        ELSE is_posting_restricted
                    END,
                    updated_at = now()
                WHERE user_uuid = v_author_uuid;
            END IF;
        END IF;
    END IF;
    RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS trg_handle_moderation_flag_and_strikes ON public.moderation_flags;
CREATE TRIGGER trg_handle_moderation_flag_and_strikes
AFTER INSERT OR UPDATE ON public.moderation_flags
FOR EACH ROW
EXECUTE FUNCTION public.fn_handle_moderation_flag_and_strikes();

-- 5.4 Retention Cutoff & No-Per-User-Trails Anonymization Procedure
CREATE OR REPLACE FUNCTION public.fn_anonymize_expired_posts()
RETURNS INTEGER
LANGUAGE plpgsql
AS $$
DECLARE
    v_rows INTEGER := 0;
BEGIN
    -- Detach reporter_uuid from expired or resolved posts to prevent per-user location trails
    UPDATE public.item_posts
    SET reporter_uuid = NULL,
        post_status = CASE
            WHEN post_status = 'ACTIVE' THEN 'EXPIRED'::public.post_status_type
            ELSE post_status
        END,
        anonymized_at = now(),
        updated_at = now()
    WHERE (expires_at <= now() OR post_status IN ('EXPIRED', 'RESOLVED'))
      AND reporter_uuid IS NOT NULL;

    GET DIAGNOSTICS v_rows = ROW_COUNT;
    RETURN v_rows;
END;
$$;

-- ----------------------------------------------------------------------------
-- 6. PRIVACY-PRESERVING VIEWS
-- ----------------------------------------------------------------------------

-- 6.1 Guest-Safe Public Feed View (Fuzzed coordinates, no reporter trail, no private claim details)
CREATE OR REPLACE VIEW public.vw_public_active_feed AS
SELECT
    p.post_uuid,
    p.post_type,
    p.title,
    p.public_summary,
    p.category_uuid,
    c.category_name,
    p.zone_uuid,
    z.zone_name,
    p.fuzzed_lat,
    p.fuzzed_lng,
    p.location_hint,
    p.dropoff_desk_label,
    p.still_there_count,
    p.last_confirmed_at,
    p.created_at,
    p.expires_at
FROM public.item_posts p
JOIN public.item_categories c ON c.category_uuid = p.category_uuid
JOIN public.campus_zones z ON z.zone_uuid = p.zone_uuid
WHERE p.post_status = 'ACTIVE'
  AND p.expires_at > now();

-- 6.2 Aggregation-Thresholded Analytics View (Enforces k >= 5 minimum records per slice)
CREATE OR REPLACE VIEW public.vw_k_anonymous_zone_analytics AS
SELECT
    z.zone_uuid,
    z.zone_name,
    c.category_uuid,
    c.category_name,
    p.post_type,
    date_trunc('week', p.created_at) AS report_week,
    COUNT(DISTINCT p.post_uuid) AS total_posts,
    COUNT(DISTINCT p.post_uuid) FILTER (WHERE p.post_status = 'RESOLVED') AS resolved_posts
FROM public.item_posts p
JOIN public.campus_zones z ON z.zone_uuid = p.zone_uuid
JOIN public.item_categories c ON c.category_uuid = p.category_uuid
GROUP BY
    z.zone_uuid,
    z.zone_name,
    c.category_uuid,
    c.category_name,
    p.post_type,
    date_trunc('week', p.created_at)
HAVING COUNT(DISTINCT p.post_uuid) >= 5;

-- ----------------------------------------------------------------------------
-- 7. ROW LEVEL SECURITY (RLS) BASELINE FOR SUPABASE
-- ----------------------------------------------------------------------------
ALTER TABLE public.users ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.campus_zones ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.item_categories ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.item_posts ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.sighting_confirmations ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.item_claims ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.moderation_flags ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.system_configs ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.backup_audit_logs ENABLE ROW LEVEL SECURITY;

-- ----------------------------------------------------------------------------
-- 8. IDEMPOTENT SEED DATA (Default System Configs, Categories, and Zones)
-- ----------------------------------------------------------------------------
INSERT INTO public.system_configs (config_key, config_value, description, min_role_to_modify)
VALUES
    ('aggregation_threshold_k', '5'::jsonb, 'Minimum distinct records (k >= 5) required to emit an analytics slice.', 'A_SYSTEM_ADMIN'),
    ('sighting_default_ttl_hours', '24'::jsonb, 'Default retention TTL in hours for hyperlocal sighting posts.', 'B_ADMIN'),
    ('lost_found_default_ttl_hours', '336'::jsonb, 'Default retention TTL in hours (14 days) for lost and found posts.', 'B_ADMIN'),
    ('max_retention_purge_days', '30'::jsonb, 'Hard retention ceiling in days before post records are permanently anonymized/purged.', 'A_SYSTEM_ADMIN'),
    ('flag_quarantine_threshold', '3'::jsonb, 'Number of distinct Contributor flags that auto-quarantine a post.', 'B_ADMIN'),
    ('guideline_strike_limit', '3'::jsonb, 'Number of confirmed Moderator guideline hits that restrict posting privileges.', 'B_ADMIN')
ON CONFLICT (config_key) DO NOTHING;

INSERT INTO public.item_categories (category_slug, category_name, description, default_ttl_hours)
VALUES
    ('ids-and-cards', 'IDs & Access Cards', 'Student IDs, government IDs, library cards, and transit passes.', 336),
    ('electronics', 'Electronics & Accessories', 'Phones, calculators, laptops, chargers, flash drives, and earbuds.', 336),
    ('keys-and-umbrellas', 'Keys, Bags & Umbrellas', 'Room/vehicle keys, pouches, backpacks, water tumblers, and umbrellas.', 336),
    ('books-and-supplies', 'Books & Academic Supplies', 'Textbooks, notebooks, lab coats, and drafting instruments.', 336),
    ('hyperlocal-sighting', 'Hyperlocal Community Sighting', 'Time-limited local availability, unattended item sighting, or campus notice.', 24)
ON CONFLICT (category_slug) DO NOTHING;

INSERT INTO public.campus_zones (zone_code, zone_name, fuzzed_center_lat, fuzzed_center_lng, fuzz_radius_meters)
VALUES
    ('VSU-UPPER-ACAD', 'Upper Campus Academic Zone', 10.7450, 124.7930, 150),
    ('VSU-LOWER-ADMIN', 'Lower Campus & Library Zone', 10.7420, 124.7910, 150),
    ('VSU-DORM-COMMONS', 'Student Commons & Dormitory Zone', 10.7400, 124.7950, 200),
    ('VSU-MARKET-GATE', 'Main Gate & Community Market Zone', 10.7380, 124.7890, 200)
ON CONFLICT (zone_code) DO NOTHING;

COMMIT;
