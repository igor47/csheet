-- migrate:up
-- Counts guesses against a login code so it can be retired after a few
-- misses; without it a 6-digit code could be brute-forced (2026-12-17).
ALTER TABLE auth_tokens ADD COLUMN failed_attempts integer NOT NULL DEFAULT 0;

-- Login codes are looked up by email case-insensitively.
CREATE INDEX idx_auth_tokens_lower_email ON auth_tokens (lower(email));

-- migrate:down
DROP INDEX idx_auth_tokens_lower_email;
ALTER TABLE auth_tokens DROP COLUMN failed_attempts;
