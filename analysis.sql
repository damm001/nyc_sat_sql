-- Create table
CREATE TABLE nyc_sat_scores (
    school_name TEXT,
    borough TEXT,
    sat_reading INTEGER,
    sat_math INTEGER,
    sat_writing INTEGER
);

-- Import CSV (SQLite syntax example)
-- .mode csv
-- .import sat_scores.csv nyc_sat_scores

-- 1. Schools failing to report information
SELECT COUNT(*) AS missing_data_schools
FROM nyc_sat_scores
WHERE sat_reading IS NULL OR sat_math IS NULL OR sat_writing IS NULL;

-- 2. Best and worst schools by SAT component
SELECT school_name, MAX(sat_math) FROM nyc_sat_scores;
SELECT school_name, MIN(sat_math) FROM nyc_sat_scores;

-- 3. Best/worst scores per component
SELECT MAX(sat_reading), MIN(sat_reading) FROM nyc_sat_scores;

-- 4. Top 10 schools by average total SAT score
SELECT school_name,
       (sat_reading + sat_math + sat_writing)/3.0 AS avg_score
FROM nyc_sat_scores
ORDER BY avg_score DESC
LIMIT 10;

-- 5. Performance by borough
SELECT borough, AVG(sat_reading), AVG(sat_math), AVG(sat_writing)
FROM nyc_sat_scores
GROUP BY borough;

-- 6. Top 5 schools in Manhattan by average SAT score
SELECT school_name,
       (sat_reading + sat_math + sat_writing)/3.0 AS avg_score
FROM nyc_sat_scores
WHERE borough = 'Manhattan'
ORDER BY avg_score DESC
LIMIT 5;