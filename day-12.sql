-- SQL Advent Calendar - Day 12
-- Title: North Pole Network Most Active Users
-- Difficulty: hard
--
-- Question:
-- The North Pole Network wants to see who's the most active in the holiday chat each day. Write a query to count how many messages each user sent, then find the most active user(s) each day. If multiple users tie for first place, return all of them.
--
-- The North Pole Network wants to see who's the most active in the holiday chat each day. Write a query to count how many messages each user sent, then find the most active user(s) each day. If multiple users tie for first place, return all of them.
--

-- Table Schema:
-- Table: npn_users
--   user_id: INT
--   user_name: VARCHAR
--
-- Table: npn_messages
--   message_id: INT
--   sender_id: INT
--   sent_at: TIMESTAMP
--

-- My Solution:

with txt AS (
  SELECT
  sender_id
  ,COUNT(sender_id) cnt_per_user
  ,DATE(sent_at) sent_at
  ,rank() over (partition by date(sent_at) order by COUNT(sender_id) DESC) rnk_txt_cnt
  FROM
  npn_messages
  GROUP BY
  sender_id, DATE(sent_at)
)
SELECT
sent_at
, user_name
, cnt_per_user as tot_text
FROM
txt
LEFT JOIN
npn_users
ON
user_id = sender_id
WHERE
rnk_txt_cnt = 1
