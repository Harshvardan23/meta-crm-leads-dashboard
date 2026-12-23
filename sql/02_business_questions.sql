-- Meta-CRM Leads Dashboard: the business questions behind the report
-- Run sql/01_create_tables.sql and import the CSV first.
-- Every answer is printed in the README, so you can check yours.

-- "Contacted" = every lead except New Lead and Not Answered (a telecaller actually got through).
-- Conversion % = joined / every lead except New Lead (leads someone has tried to call).

-- ------------------------------------------------------------
-- Q1. What does the funnel look like, from lead to joiner?
-- ------------------------------------------------------------
SELECT
    COUNT(DISTINCT interakt_id)                                                          AS total_leads,
    COUNT(DISTINCT CASE WHEN status IN ('New Lead','Not Answered') THEN interakt_id END) AS unworked_leads,
    COUNT(DISTINCT CASE WHEN COALESCE(status,'') NOT IN ('New Lead','Not Answered') THEN interakt_id END) AS contacted_leads,
    COUNT(DISTINCT CASE WHEN status IN ('Not Qualified','Qualified','Joined') THEN interakt_id END) AS interested_leads,
    COUNT(DISTINCT CASE WHEN status IN ('Qualified','In-transit','Joined') THEN interakt_id END)    AS qualified_leads,
    COUNT(DISTINCT CASE WHEN status = 'Joined' THEN interakt_id END)                     AS joined_leads,
    ROUND(100.0 * COUNT(DISTINCT CASE WHEN status = 'Joined' THEN interakt_id END)
          / COUNT(DISTINCT CASE WHEN COALESCE(status,'') <> 'New Lead' THEN interakt_id END), 2) AS conversion_pct,
    ROUND(AVG(CASE WHEN status = 'Joined' THEN days_to_closure END), 1)                 AS avg_days_to_convert
FROM leads
WHERE interakt_id IS NOT NULL;

-- ------------------------------------------------------------
-- Q2. Which telecallers carry the most leads, and who turns them into joiners?
-- ------------------------------------------------------------
SELECT
    account_owner,
    COUNT(*)                                                          AS leads,
    COUNT(*) FILTER (WHERE COALESCE(status,'') NOT IN ('New Lead','Not Answered')) AS contacted,
    COUNT(*) FILTER (WHERE status = 'Joined')                         AS joined,
    ROUND(100.0 * COUNT(*) FILTER (WHERE COALESCE(status,'') NOT IN ('New Lead','Not Answered')) / COUNT(*), 1) AS contact_rate_pct
FROM leads
WHERE interakt_id IS NOT NULL
GROUP BY account_owner
ORDER BY leads DESC;

-- ------------------------------------------------------------
-- Q3. Which campaigns bring joiners, not just leads?
-- ------------------------------------------------------------
SELECT
    COALESCE(campaign_name, '(no campaign)')  AS campaign_name,
    COUNT(*)                                  AS leads,
    COUNT(*) FILTER (WHERE status = 'Joined') AS joined,
    ROUND(100.0 * COUNT(*) FILTER (WHERE status = 'Joined') / COUNT(*), 2) AS join_rate_pct
FROM leads
WHERE interakt_id IS NOT NULL
GROUP BY 1
HAVING COUNT(*) >= 300
ORDER BY joined DESC, leads DESC;

-- ------------------------------------------------------------
-- Q4. Where do leads sit in the pipeline right now?
-- ------------------------------------------------------------
SELECT
    COALESCE(status, '(blank)') AS status,
    COUNT(*)                    AS leads,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 1) AS pct_of_leads
FROM leads
WHERE interakt_id IS NOT NULL
GROUP BY 1
ORDER BY CASE COALESCE(status, '(blank)')
    WHEN 'New Lead' THEN 1 WHEN 'Not Answered' THEN 2 WHEN 'Follow up' THEN 3
    WHEN 'Qualified' THEN 4 WHEN 'Offer Accepted' THEN 5 WHEN 'In-transit' THEN 6
    WHEN 'Joined' THEN 7 WHEN 'Dropout' THEN 8 WHEN 'Not Interested' THEN 9
    WHEN 'Not Qualified' THEN 10 ELSE 11 END, leads DESC;

-- ------------------------------------------------------------
-- Q5. Why do leads say no? (call disposition of lost leads)
-- ------------------------------------------------------------
SELECT
    call_disposition,
    COUNT(*) AS lost_leads,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 1) AS pct
FROM leads
WHERE status IN ('Not Interested','Not Qualified')
  AND call_disposition IS NOT NULL
GROUP BY call_disposition
ORDER BY lost_leads DESC
LIMIT 8;

-- ------------------------------------------------------------
-- Q6. When do leads arrive? Month by month, with joiners
-- ------------------------------------------------------------
SELECT
    DATE_TRUNC('month', created_date)::DATE   AS month,
    COUNT(*)                                  AS leads,
    COUNT(*) FILTER (WHERE status = 'Joined') AS joined
FROM leads
WHERE interakt_id IS NOT NULL AND created_date IS NOT NULL
GROUP BY 1
ORDER BY 1;

-- ------------------------------------------------------------
-- Q7. Does lead rank (priority) decide who gets called?
--     Shares are of ALL leads, the same way the dashboard's rank table shows them.
-- ------------------------------------------------------------
SELECT lead_rank, leads, pct_of_all_leads, pct_of_contacted
FROM (
    SELECT
        lead_rank,
        COUNT(*) AS leads,
        ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 2) AS pct_of_all_leads,
        ROUND(100.0 * COUNT(*) FILTER (WHERE COALESCE(status,'') NOT IN ('New Lead','Not Answered'))
              / SUM(COUNT(*) FILTER (WHERE COALESCE(status,'') NOT IN ('New Lead','Not Answered'))) OVER (), 2) AS pct_of_contacted
    FROM leads
    WHERE interakt_id IS NOT NULL
    GROUP BY lead_rank
) t
WHERE lead_rank IS NOT NULL
ORDER BY lead_rank DESC;
