-- Meta-CRM Leads Dashboard: PostgreSQL table
-- One row = one lead in the Interakt CRM (WhatsApp + Meta Lead Ads).
-- Columns are in the same order as the CSV, with clean snake_case names.
-- Free-text fields typed in by telecallers (gender, age, date of birth...) stay TEXT,
-- because real CRM data is messy. That's part of the lesson.

SET datestyle = 'ISO, MDY';   -- the CSV writes dates as 9/1/2026 (month/day/year)

DROP TABLE IF EXISTS leads;
CREATE TABLE leads (
    phone_number         BIGINT,        -- CSV header: "youtube phone number"
    country_code         INT,           -- CSV header: "Youtube country code"
    lead_name            TEXT,          -- CSV header: "Youtube Name"
    created_date         DATE,          -- CSV header: "Youtube creation date"
    last_modified_date   DATE,          -- CSV header: "Youtube last modified date"
    tags                 TEXT,
    user_id              TEXT,
    interakt_id          TEXT,          -- CSV header: "Interakt ID"
    entry_channel        TEXT,
    channel_type         TEXT,
    status               TEXT,
    account_owner        TEXT,          -- CSV header: "Youtube Account Owner Name"
    account_owner_email  TEXT,          -- CSV header: "Yotube Account Owner Email"
    closure_due_on       DATE,
    deal_value           NUMERIC,
    whatsapp_opted_in    BOOLEAN,
    lead_source          TEXT,
    internal_lead_source TEXT,
    campaign_name        TEXT,          -- CSV header: "Youtube Campaign Names"
    campaign_id          TEXT,
    course_name          TEXT,          -- CSV header: "Youtube Course Name"
    timeline             DATE,
    time_slot            TEXT,
    state                TEXT,
    city                 TEXT,
    call_disposition     TEXT,
    remarks              TEXT,
    company_name         TEXT,
    gender               TEXT,
    age_in_years         TEXT,
    date_of_birth        TEXT,
    date_of_joining      TEXT,
    employee_id          TEXT,
    father_s_name        TEXT,
    mother_s_name        TEXT,
    qualification        TEXT,
    year_of_passing      INT,
    years_of_experience  NUMERIC,
    jobs                 TEXT,
    work_specialisation  TEXT,
    current_salary       NUMERIC,
    expected_salary      NUMERIC,
    preferred_city       TEXT,
    preferred_state      TEXT,
    willing_to_relocate  BOOLEAN,
    current_pincode      TEXT,
    location             TEXT,
    lead_rank            INT,           -- CSV header: "Rank"
    source_id            TEXT,
    source_url           TEXT,
    marked_as_spam       TEXT,
    stage_updated_at     DATE,
    stage_uuid           TEXT,
    owner_uuid           TEXT,
    lead_age_days        INT,           -- CSV header: "Lead Age (Days)"
    days_to_closure      INT,
    row_hash             TEXT           -- CSV header: "_row_hash"
);

-- Unzip data/Meta_CRM_leads_data.zip first, then (psql):
-- \copy leads FROM 'Meta CRM leads - Interakt Leads raw.csv' WITH (FORMAT csv, HEADER true)
-- Or in pgAdmin: right-click leads -> Import/Export Data -> Import -> Header: on.
-- Check: SELECT COUNT(*) FROM leads;  -> 21,772 rows (21,771 leads + 1 blank export row)
