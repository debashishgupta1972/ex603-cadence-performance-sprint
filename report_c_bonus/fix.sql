-- Use the same index as Report A to find the latest plays.
SELECT p.played_at, s.title
FROM plays AS p
JOIN songs AS s ON s.song_id = p.track_id
WHERE p.user_id = 1
ORDER BY p.played_at DESC
LIMIT 50;
