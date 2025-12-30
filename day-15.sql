-- SQL Advent Calendar - Day 15
-- Title: The Grinch's Mischief Tracker
-- Difficulty: hard
--
-- Question:
-- The Grinch is tracking his daily mischief scores to see how his behavior changes over time. Can you find how many points his score increased or decreased each day compared to the previous day?
--
-- The Grinch is tracking his daily mischief scores to see how his behavior changes over time. Can you find how many points his score increased or decreased each day compared to the previous day?
--

-- Table Schema:
-- Table: grinch_mischief_log
--   log_date: DATE
--   mischief_score: INTEGER
--

-- My Solution:

SELECT
  p.log_date previous
  ,n.log_date next
  ,n.mischief_score - p.mischief_score score_change
  ,p.mischief_score prev_score
  ,n.mischief_score next_score
FROM
grinch_mischief_log p
LEFT JOIN
grinch_mischief_log n
ON 
n.log_date = date(p.log_date, '+1 days')
