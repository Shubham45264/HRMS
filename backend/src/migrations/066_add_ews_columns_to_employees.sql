-- Migration 066: Add EWS (Early Warning System) columns to employees table
ALTER TABLE employees
  ADD COLUMN IF NOT EXISTS is_ews BOOLEAN NOT NULL DEFAULT FALSE,
  ADD COLUMN IF NOT EXISTS ews_reason TEXT DEFAULT '',
  ADD COLUMN IF NOT EXISTS ews_updated_at TIMESTAMPTZ;
