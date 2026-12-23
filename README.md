<p align="center">
  <img src="images/banner.png" alt="Meta-CRM Leads Dashboard by Harsh Kumar" width="100%">
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Looker%20Studio-002349?style=for-the-badge&logo=looker&logoColor=c29b40" alt="Looker Studio">
  <img src="https://img.shields.io/badge/Google%20Sheets-002349?style=for-the-badge&logo=googlesheets&logoColor=c29b40" alt="Google Sheets">
  <img src="https://img.shields.io/badge/Meta%20Lead%20Ads-002349?style=for-the-badge&logo=meta&logoColor=c29b40" alt="Meta Lead Ads">
  <img src="https://img.shields.io/badge/PostgreSQL-002349?style=for-the-badge&logo=postgresql&logoColor=c29b40" alt="PostgreSQL">
  <img src="https://img.shields.io/badge/Data-free%20to%20download-c29b40?style=for-the-badge" alt="Data free to download">
</p>

<p align="center">
  <a href="#-download-the-data"><b>📥 Download the data</b></a> &nbsp;·&nbsp;
  <a href="BUILD_GUIDE.md"><b>🛠️ Build it yourself</b></a> &nbsp;·&nbsp;
  <a href="sql/02_business_questions.sql"><b>🧮 SQL</b></a> &nbsp;·&nbsp;
  <a href="https://harshvardan23.github.io/Harsh_business_analyst_portfolio/"><b>🌐 Portfolio</b></a> &nbsp;·&nbsp;
  <a href="https://www.instagram.com/datadudeharsh/"><b>🎥 Tutorials on Instagram</b></a>
</p>

> **Real work, morphed data.** I built this dashboard at Lernern for the hiring and telecalling team. Names, phone numbers, campaigns and figures in this repo are morphed, so you can download everything and rebuild it yourself.

---

## 📚 Table of contents

1. [The problem](#-the-problem)
2. [What I built](#-what-i-built)
3. [The full dashboard](#%EF%B8%8F-the-full-dashboard)
4. [How the data moves](#-how-the-data-moves)
5. [Download the data](#-download-the-data)
6. [Business questions answered](#-business-questions-answered)
7. [Build it yourself](#%EF%B8%8F-build-it-yourself)
8. [What's in this repo](#-whats-in-this-repo)

---

## 🎯 The problem

Lernern runs Meta (Facebook and Instagram) lead-ad campaigns to find candidates for jobs and apprenticeships. Every lead lands in the **Interakt CRM** on WhatsApp, and a team of telecallers ("account owners") calls them, moving each lead through stages: New Lead → Follow up → Qualified → Offer Accepted → In-transit → **Joined**.

Campaigns were bringing in thousands of leads a month, but the team only counted **leads in**. Managers needed to know:

- how many leads actually get **contacted**, and how many **join**
- which **telecallers** and which **campaigns** turn leads into joiners
- where leads **get stuck** in the pipeline, and **why** they say no
- how **fast** a lead converts

## 🧩 What I built

One Looker Studio report for the hiring head, team leads and the marketing team who run the ads.

| Section | What it answers |
| --- | --- |
| **Executive summary** | Total leads, contacted leads, conversion % and average days to convert, each with week-on-week change, plus a lead funnel from total to joined. |
| **Lead performance matrix** | Leads per account owner, week by week, drilling down to status and campaign. |
| **Acquisition and conversion trend** | Total leads vs joined leads, from year down to month. |
| **Sourcing breakdown** | Total vs joined leads for every account owner and campaign pair (97 rows). |
| **Pipeline stages** | Every owner and campaign across the 10 stages, from New Lead to Not Qualified. |
| **Lead influx and priority** | Leads by weekday down to the hour, and how lead rank compares with who gets contacted. |
| **Lead summary** | Lead-level detail: name, status, creation date, gender, age and call disposition. |

**Filters:** status and date range.

| 21,771 | 11,507 | 0.58% | 14 days |
| :---: | :---: | :---: | :---: |
| total leads | contacted leads | conversion | average days to convert |

## 🖼️ The full dashboard

<p align="center"><img src="images/full-dashboard.png" alt="The full Meta-CRM Leads dashboard" width="100%"></p>

## 🔄 How the data moves

<p align="center"><img src="images/data-flow.png" alt="Meta Lead Ads to Lead CRM to Google Sheets to Looker Studio" width="100%"></p>

1. **Meta Lead Ads:** a candidate fills in the form on a Facebook or Instagram ad.
2. **Interakt CRM:** the lead arrives on WhatsApp with its campaign. Leads also come in through bulk uploads, the Lernern app and WhatsApp messages. Telecallers log every call: status, call disposition and remarks.
3. **Google Sheets:** the CRM export lands in one sheet, *Interakt Leads raw*, with one row per lead.
4. **Looker Studio:** reads that sheet directly, and calculated fields turn statuses into the funnel, conversion and pipeline stages.

## 📥 Download the data

Everything the dashboard uses is in **[`data/Meta_CRM_leads_data.zip`](data/Meta_CRM_leads_data.zip)** (1.3 MB). Click it, then **⬇ Download raw file**, and unzip it. You get one CSV:

| File | Rows | One row is… |
| --- | ---: | --- |
| `Meta CRM leads - Interakt Leads raw.csv` | 21,772 | a lead (21,771 leads, plus one blank row from the export) |

Want a quick look first? The first 200 rows are in [`sample_leads.csv`](data/sample_leads.csv), and GitHub shows them as a table.

> ⚠️ **This is real CRM data, so it's messy.** Telecallers type gender as "Mel" or "Mael", age as "24 - 26", and date of birth in three different formats. That's on purpose. Cleaning it is part of the job.

<details>
<summary><b>Data dictionary: the columns that matter</b></summary>

| Column | Meaning |
| --- | --- |
| `Interakt ID` | Unique ID of the lead in the CRM. **Count this one** for total leads. |
| `youtube phone number`, `Youtube Name` | The lead's WhatsApp number and name |
| `Youtube creation date` | The day the lead came in (M/D/YYYY) |
| `Status` | Pipeline stage: New Lead, Not Answered, Follow up, Qualified, Offer Accepted, In-transit, Joined, Dropout, Not Interested, Not Qualified |
| `Youtube Account Owner Name` | The telecaller who owns the lead |
| `Youtube Campaign Names`, `Campaign ID` | The Meta campaign it came from. Blank means a bulk upload, the app or WhatsApp. |
| `Lead Source`, `Internal Lead Source`, `Entry Channel` | Where and how the lead entered the CRM (META, API, Bulk Upload, WhatsApp…) |
| `Call Disposition`, `Remarks` | The outcome of the last call, and the telecaller's note |
| `Rank` | Lead priority score, from 0 to 9 |
| `Gender`, `Age in Years`, `Qualification`, `State`, `City` | What the candidate told the telecaller (free text) |
| `Days to Closure` | Days from creation to closing the lead. Used for *Avg days to convert*. |
| `Lead Age (Days)` | How old the lead is today |

</details>

## ❓ Business questions answered

Every query is in [`sql/02_business_questions.sql`](sql/02_business_questions.sql). Load the table with [`sql/01_create_tables.sql`](sql/01_create_tables.sql), which gives every column a clean snake_case name, then run the queries in PostgreSQL and check your output against the answers below.

### 1. What does the funnel look like, from lead to joiner?

<img src="images/executive-summary.png" alt="Executive summary and lead funnel" width="100%">

```sql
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
```

<details><summary><b>Answer</b></summary>

|   total_leads |   unworked_leads |   contacted_leads |   interested_leads |   qualified_leads |   joined_leads |   conversion_pct |   avg_days_to_convert |
|--------------:|-----------------:|------------------:|-------------------:|------------------:|---------------:|-----------------:|----------------------:|
|        21,771 |           10,263 |            11,508 |              2,067 |               713 |            104 |             0.58 |                  14.5 |

</details>

Out of **21,771** leads, almost half (**10,263**) have never been reached: they're still New Lead or Not Answered. Only **104** joined. That's the 0.58% conversion on the dashboard: joined leads out of every lead someone has tried to call. The leads that did join took **14 days** on average.

> 💡 The dashboard tile shows 11,507 contacted leads and this query returns 11,508. The difference is one lead with no creation date, which the report's date-range control leaves out.

---

### 2. Which telecallers carry the most leads, and who turns them into joiners?

<img src="images/owner-performance-matrix.png" alt="Lead performance matrix by account owner" width="100%">

```sql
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
```

<details><summary><b>Answer</b></summary>

| account_owner   |   leads |   contacted |   joined |   contact_rate_pct |
|:----------------|--------:|------------:|---------:|-------------------:|
| Riya Rao        |   6,313 |       2,238 |        6 |               35.5 |
| Diya Swain      |   3,960 |       2,559 |       51 |               64.6 |
| Sneha Kapoor    |   2,466 |       1,881 |        7 |               76.3 |
| Ananya Singh    |   2,456 |       1,499 |       23 |                 61 |
| Neha Joseph     |   2,354 |       1,072 |        8 |               45.5 |
| Isha Chaudhary  |   2,147 |       1,059 |        5 |               49.3 |
| Indian User     |     979 |         595 |        1 |               60.8 |
| Priya Verma     |     620 |         288 |        0 |               46.5 |
| Rohan Das       |     336 |         226 |        0 |               67.3 |
| Rahul Malhotra  |      93 |          69 |        0 |               74.2 |
| Pooja Patil     |      16 |           5 |        0 |               31.3 |
| Vivek Sharma    |      14 |           7 |        3 |                 50 |
| Meera Joshi     |       6 |           3 |        0 |                 50 |
| Simran Saxena   |       5 |           4 |        0 |                 80 |
| Sunita Ghosh    |       2 |           0 |        0 |                  0 |
| Tanvi Kulkarni  |       2 |           1 |        0 |                 50 |
| Amit Mohanty    |       2 |           2 |        0 |                100 |

</details>

Riya Rao holds the most leads (**6,313**) but has reached only **35.5%** of them, and **6** have joined. Diya Swain has fewer leads (3,960) but contacted **64.6%** and brought in **51 joiners**, nearly half of the 104. Spreading leads more evenly would get more of them called.

---

### 3. Which campaigns bring joiners, not just leads?

<img src="images/sourcing-breakdown.png" alt="Sourcing breakdown by account owner and campaign" width="100%">

```sql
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
```

<details><summary><b>Answer</b></summary>

| campaign_name           |   leads |   joined |   join_rate_pct |
|:------------------------|--------:|---------:|----------------:|
| (no campaign)           |   8,204 |       81 |            0.99 |
| Nexus_Regional_Hub      |   1,916 |        5 |            0.26 |
| Crest_Apprentice_Prog   |   1,426 |        4 |            0.28 |
| Beacon_Taskforce_Omega  |   1,922 |        3 |            0.16 |
| Zenith_Operations_Delta |   1,732 |        3 |            0.17 |
| Apex_Project_Alpha_02   |     419 |        3 |            0.72 |
| Pulse_Dynamic_Prime     |   1,508 |        2 |            0.13 |
| Velocity_Auto_Track     |     897 |        1 |            0.11 |
| Aura_Southern_Drive     |   1,367 |        0 |               0 |
| Titan_Unit_Extended     |   1,006 |        0 |               0 |
| Horizon_Draft_Pool      |     555 |        0 |               0 |

</details>

This lists campaigns with at least 300 leads. Big campaigns such as Beacon_Taskforce_Omega (1,922 leads) and Zenith_Operations_Delta (1,732) produced only 3 joiners each, and Aura_Southern_Drive and Titan_Unit_Extended produced none. Most joiners (**81 of 104**) came from leads with **no campaign tag** (bulk uploads, the app and WhatsApp), which is a tracking gap in itself.

---

### 4. Where do leads sit in the pipeline right now?

<img src="images/pipeline-stages.png" alt="Pipeline stages by account owner and campaign" width="100%">

```sql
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
```

<details><summary><b>Answer</b></summary>

| status                    |   leads |   pct_of_leads |
|:--------------------------|--------:|---------------:|
| New Lead                  |   3,724 |           17.1 |
| Not Answered              |   6,539 |             30 |
| Follow up                 |   3,516 |           16.1 |
| Qualified                 |     585 |            2.7 |
| Offer Accepted            |      90 |            0.4 |
| In-transit                |      24 |            0.1 |
| Joined                    |     104 |            0.5 |
| Dropout                   |     122 |            0.6 |
| Not Interested            |   5,342 |           24.5 |
| Not Qualified             |   1,378 |            6.3 |
| (blank)                   |     293 |            1.3 |
| Offer diff role           |      43 |            0.2 |
| Unmapped: b9cdc46b...     |       7 |              0 |
| Date of Joining Confirmed |       4 |              0 |

</details>

**30%** of leads are stuck at Not Answered and **17%** have never been touched. The middle of the funnel is very thin: 585 Qualified, 90 Offer Accepted, 24 In-transit. More leads drop out after an offer (122) than join (104).

---

### 5. Why do leads say no?

```sql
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
```

<details><summary><b>Answer</b></summary>

| call_disposition     |   lost_leads |   pct |
|:---------------------|-------------:|------:|
| Location Constraint  |        1,222 |  21.8 |
| Already Working      |          965 |  17.2 |
| Age Issue            |          754 |  13.4 |
| Profile / Data Issue |          716 |  12.8 |
| Personal Constraints |          677 |  12.1 |
| Not Reachable/Failed |          608 |  10.8 |
| Salary Mismatch      |          434 |   7.7 |
| Follow-up Required   |          127 |   2.3 |

</details>

Among leads marked Not Interested or Not Qualified, **location** is the biggest reason (21.8%), followed by **already working** (17.2%) and **age** (13.4%). These are targeting problems, so they are worth fixing in the ad audience settings, not on the phone.

---

### 6. When do leads arrive? Month by month, with joiners

<img src="images/acquisition-and-conversion-trend.png" alt="Lead acquisition and conversion trend" width="100%">

```sql
SELECT
    DATE_TRUNC('month', created_date)::DATE   AS month,
    COUNT(*)                                  AS leads,
    COUNT(*) FILTER (WHERE status = 'Joined') AS joined
FROM leads
WHERE interakt_id IS NOT NULL AND created_date IS NOT NULL
GROUP BY 1
ORDER BY 1;
```

<details><summary><b>Answer</b></summary>

| month      |   leads |   joined |
|:-----------|--------:|---------:|
| 2026-01-01 |     193 |        0 |
| 2026-02-01 |     770 |        4 |
| 2026-03-01 |   2,234 |        4 |
| 2026-04-01 |   2,401 |       64 |
| 2026-05-01 |     737 |        5 |
| 2026-06-01 |   2,453 |        7 |
| 2026-07-01 |   4,954 |        3 |
| 2026-08-01 |   1,844 |        8 |
| 2026-09-01 |   5,074 |        8 |
| 2026-10-01 |   1,023 |        1 |
| 2026-11-01 |      87 |        0 |

</details>

Leads peak in **September (5,074)** and **July (4,954)**, but joiners don't follow: **April** brought **64** of the 104 joiners from only 2,401 leads. More leads don't automatically mean more hires.

---

### 7. Does lead rank (priority) decide who gets called?

<img src="images/lead-influx-and-priority.png" alt="Lead influx by weekday and lead rank vs contacted" width="100%">

```sql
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
```

<details><summary><b>Answer</b></summary>

|   lead_rank |   leads |   pct_of_all_leads |   pct_of_contacted |
|------------:|--------:|-------------------:|-------------------:|
|           9 |     143 |               0.66 |               0.57 |
|           8 |      56 |               0.26 |               0.34 |
|           7 |   1,078 |               4.95 |               5.56 |
|           6 |     755 |               3.47 |               4.08 |
|           5 |     325 |               1.49 |               1.42 |
|           4 |     161 |               0.74 |               0.83 |
|           3 |     154 |               0.71 |               0.56 |
|           2 |   9,322 |              42.82 |              36.61 |
|           1 |     896 |               4.12 |               4.57 |
|           0 |     287 |               1.32 |               1.17 |

</details>

These shares are the same ones in the dashboard's rank table. **Rank 2** makes up **42.8%** of all leads but only **36.6%** of contacted leads, while ranks 6 and 7 get called a little more than their share. The weekday chart next to it shows leads spike on **Monday (4,878)** and **Wednesday (5,063)**, and **Sunday** brings the most joiners (58).

## 🛠️ Build it yourself

The full click-by-click guide is in **[BUILD_GUIDE.md](BUILD_GUIDE.md)**. In short:

1. **Get the data in:** unzip the file and import the CSV into a Google Sheet. (Or load it into PostgreSQL with `sql/01_create_tables.sql`.)
2. **Connect Looker Studio** to the sheet.
3. **Create the calculated fields:** *Total Leads*, *Contacted Leads*, *Joined Leads*, *Conversion %*, *Avg days to convert* and *Pipeline stage*. All the formulas are in the guide.
4. **Build the sections**, top to bottom, and check your numbers against this README.

> 🎥 I'm teaching this build live on **[Instagram @datadudeharsh](https://www.instagram.com/datadudeharsh/)**. Download the data, follow along, and tag me when yours is done.

## 📁 What's in this repo

```
meta-crm-leads-dashboard/
├── README.md                    ← you are here: the case study
├── BUILD_GUIDE.md               ← step-by-step rebuild in Looker Studio
├── data/
│   ├── Meta_CRM_leads_data.zip  ← the full CSV
│   └── sample_leads.csv         ← first 200 rows, viewable on GitHub
├── sql/
│   ├── 01_create_tables.sql     ← PostgreSQL table + import
│   └── 02_business_questions.sql
└── images/                      ← banner, data flow, dashboard screenshots
```

---

<p align="center">
  Built by <b>Harsh Kumar</b>, Business Analyst ·
  <a href="https://harshvardan23.github.io/Harsh_business_analyst_portfolio/">Portfolio</a> ·
  <a href="https://www.linkedin.com/in/harsh-kumar-99263b283/">LinkedIn</a> ·
  <a href="https://www.instagram.com/datadudeharsh/">Instagram</a> ·
  <a href="https://github.com/Harshvardan23">More projects</a>
  <br><br>
  If this helped you, <b>⭐ star the repo</b> so others can find it.
</p>
