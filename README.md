# EX603 Unit 7 — Cadence Performance Sprint

**Student** Debashish Gupta

I sped up three music reports. I ran the original and updated queries in DataGrip on my local PostgreSQL 16.15 database with 3,000,226 plays. The plans show that Reports A and B returned 20 rows each and bonus Report C returned 50 rows, both before and after the changes.

## Results

| Report | Before | After | What changed |
| --- | --- | --- | --- |
| [A · Your Top Songs This Year](report_a/fix.sql) | [122.295 ms](report_a/before_plan.txt) | [4.049 ms](report_a/after_plan.txt) | An index took PostgreSQL straight to the listener’s 10,040 plays from 2025. |
| [B · Top Listeners This Month](report_b/fix.sql) | [294.453 ms](report_b/before_plan.txt) | [126.596 ms](report_b/after_plan.txt) | PostgreSQL used an index to find the December plays and read their durations directly from the index. |
| [C · Your Recent Listening](report_c_bonus/fix.sql) | [60.532 ms](report_c_bonus/before_plan.txt) | [0.106 ms](report_c_bonus/after_plan.txt) | PostgreSQL used Report A’s index in reverse to find the listener’s 50 latest plays. |

The [index file](indexes.sql) keeps one index for looking up plays by listener and one for looking up plays by date across all listeners. The [region recommendation](schema_recommendation.md) explains where I would store each listener’s region.

## Run in DataGrip

1. Connect to a fresh Cadence database. I used `ex603_cadence` to keep this work separate from my social media project.
2. Turn on auto-commit and run `music_streaming_DDL_unit4.sql`, `load_data_music_streaming_unit4.sql`, and `load_data_unit7_scaleup.sql` in that order. The last script should show about 3,000,226 plays.
3. Use the first line below to check which indexes already exist. Remove any extra indexes you made for the lessons, then run the last two lines.

   ```sql
   SELECT indexname FROM pg_indexes WHERE tablename = 'plays';
   CREATE INDEX IF NOT EXISTS idx_plays_played_at ON plays (played_at);
   ANALYZE plays;
   ```

4. Put `EXPLAIN (ANALYZE, BUFFERS)` above each original query and save the output as `before_plan.txt` in its report folder.
5. Run [indexes.sql](indexes.sql) and then `ANALYZE plays;`. Put `EXPLAIN (ANALYZE, BUFFERS)` above each query in `fix.sql` and save the output as `after_plan.txt`.
