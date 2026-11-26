-- Apply indexes.sql before running this query.
SELECT s.song_id, s.title, COUNT(*) AS play_count
FROM plays AS p
JOIN songs AS s ON s.song_id = p.track_id
WHERE p.user_id = 1
  AND p.played_at >= DATE '2025-01-01'
  AND p.played_at <  DATE '2026-01-01'
GROUP BY s.song_id, s.title
ORDER BY play_count DESC, s.song_id ASC
LIMIT 20;
