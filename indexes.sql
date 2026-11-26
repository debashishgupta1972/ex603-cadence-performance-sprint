BEGIN;

-- Reports A and C find plays by listener and date, with the song ID available in the index.
CREATE INDEX IF NOT EXISTS idx_plays_user_played_at
    ON plays (user_id, played_at) INCLUDE (track_id);

-- Report B finds December plays and reads listener IDs and durations from the same index.
CREATE INDEX IF NOT EXISTS idx_plays_played_at_covering
    ON plays (played_at) INCLUDE (user_id, play_duration_seconds);

-- The new date index already provides the original date lookup.
DROP INDEX IF EXISTS idx_plays_played_at;

COMMIT;
