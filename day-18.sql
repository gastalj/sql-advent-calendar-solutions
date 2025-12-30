-- SQL Advent Calendar - Day 18
-- Title: 12 Days of Data - Progress Tracking
-- Difficulty: hard
--
-- Question:
-- Over the 12 days of her data challenge, Data Dawn tracked her daily quiz scores across different subjects. Can you find each subject's first and last recorded score to see how much she improved?
--
-- Over the 12 days of her data challenge, Data Dawn tracked her daily quiz scores across different subjects. Can you find each subject's first and last recorded score to see how much she improved?
--

-- Table Schema:
-- Table: daily_quiz_scores
--   subject: VARCHAR
--   quiz_date: DATE
--   score: INTEGER
--

-- My Solution:

WITH mn AS (
    SELECT subject, MIN(quiz_date) AS min_date
    FROM daily_quiz_scores
    GROUP BY subject
),
mx AS (
    SELECT subject, MAX(quiz_date) AS max_date
    FROM daily_quiz_scores
    GROUP BY subject
)
SELECT
    d1.subject,
    d1.score AS first_score,
    d2.score AS last_score,
    d2.score - d1.score AS improvement
FROM mn
JOIN daily_quiz_scores d1
    ON d1.subject = mn.subject
   AND d1.quiz_date = mn.min_date
JOIN mx
JOIN daily_quiz_scores d2
    ON d2.subject = mx.subject
   AND d2.quiz_date = mx.max_date
   AND mn.subject = mx.subject;
