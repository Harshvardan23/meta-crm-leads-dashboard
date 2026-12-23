<p align="center"><img src="images/banner.png" alt="Meta-CRM Leads Dashboard" width="100%"></p>

# 🛠️ Build guide: Meta-CRM Leads Dashboard

**Time needed:** about 2 hours. **Cost:** ₹0. **You need:** a Google account.

Follow these parts in order. At the end of each one there's a ✅ **check** with the numbers you should see. If yours match, move on.

| Part | What you do | Time |
| --- | --- | --- |
| [1](#part-1-get-the-data-into-google-sheets) | Get the data into Google Sheets | 10 min |
| [2](#part-2-connect-looker-studio) | Connect Looker Studio and set the theme | 10 min |
| [3](#part-3-create-the-calculated-fields) | Create the calculated fields | 20 min |
| [4](#part-4-build-the-report-section-by-section) | Build the report, section by section | 75 min |
| [5](#part-5-optional-practise-the-sql-in-postgresql) | Optional: practise the SQL in PostgreSQL | 30 min |

---

## Part 1: Get the data into Google Sheets

1. Download [`data/Meta_CRM_leads_data.zip`](data/Meta_CRM_leads_data.zip). Click the file, then the **⬇ Download raw file** button, and unzip it.
2. Open [sheets.new](https://sheets.new) to start a blank Google Sheet, and name it **Meta CRM leads**.
3. **File → Import → Upload** → pick `Meta CRM leads - Interakt Leads raw.csv` → Import location: **Replace current sheet** → **Import data**.
4. Rename the tab to `Interakt Leads raw`.

✅ **Check:** the tab has **21,772** data rows under the header. One of them is a blank export row with no `Interakt ID`. That's why every count below uses `Interakt ID`.

> 💡 The `Youtube` prefix on some column names (and the "Yotube" typo) is how the export came out. Keep the names as they are, so the formulas below work when you copy them.

## Part 2: Connect Looker Studio

1. Go to [lookerstudio.google.com](https://lookerstudio.google.com) → **Blank report**.
2. Pick **Google Sheets** → **Meta CRM leads** → the `Interakt Leads raw` tab → **Add**.
3. **Resource → Manage added data sources → Edit**, and set these field types:
   - `Interakt ID`, `youtube phone number`, `Campaign ID`, `User ID`: **Text**. IDs are labels, not numbers to add up.
   - `Youtube creation date`: **Date (YYYYMMDD)**. Looker reads 9/1/2026 correctly once it's a date.
   - `Rank`: **Text**, so it works as a dimension in the rank table.
   - `Days to Closure`: **Number**, aggregation **Average**.
4. **Theme and layout → Customize**. These are the colours in my report:

| Use | Colour |
| --- | --- |
| Page header bar, table headers, funnel top | `#0E5E5D` teal |
| Section tabs ("EXECUTIVE SUMMARY") | `#175DCC` blue |
| Headline tile, filter buttons, funnel bottom | `#19224D` navy |
| Line 1 (total leads) | `#19224D` navy, with a light grey area fill |
| Line 2 (joined leads) | `#EB9E36` orange, dashed |
| Table heatmap | `#C5CAE8` lavender and `#D6ECD7` green |

Font: **Roboto** everywhere. Canvas: **1400 × 2350 px** (Page → Current page settings → Canvas size → Custom).

## Part 3: Create the calculated fields

To add each one: **Resource → Manage added data sources → Edit → Add a field**.

| Field name | Formula |
| --- | --- |
| Total Leads | `COUNT_DISTINCT(Interakt ID)` |
| Unworked Leads | `COUNT_DISTINCT(CASE WHEN Status IN ("New Lead", "Not Answered") THEN Interakt ID END)` |
| Contacted Leads | `COUNT_DISTINCT(CASE WHEN Status IN ("New Lead", "Not Answered") THEN NULL ELSE Interakt ID END)` |
| Interested Leads | `COUNT_DISTINCT(CASE WHEN Status IN ("Not Qualified", "Qualified", "Joined") THEN Interakt ID END)` |
| Qualified Leads | `COUNT_DISTINCT(CASE WHEN Status IN ("Qualified", "In-transit", "Joined") THEN Interakt ID END)` |
| Joined Leads | `COUNT_DISTINCT(CASE WHEN Status = "Joined" THEN Interakt ID END)` |
| Conversion % | `Joined Leads / COUNT_DISTINCT(CASE WHEN Status = "New Lead" THEN NULL ELSE Interakt ID END)`, type **Percent** |
| Avg days to convert | `AVG(CASE WHEN Status = "Joined" THEN Days to Closure END)`, 0 decimals |
| Pipeline stage | see below |
| Weekday | `FORMAT_DATETIME("%A", Youtube creation date)` |

**Pipeline stage** puts a number in front of each status, so the columns sort in funnel order:

```
CASE
  WHEN Status = "New Lead"       THEN "01.New Lead"
  WHEN Status = "Not Answered"   THEN "02.Not Answered"
  WHEN Status = "Follow up"      THEN "03.Follow up"
  WHEN Status = "Qualified"      THEN "04.Qualified"
  WHEN Status = "Offer Accepted" THEN "05.Offer Accepted"
  WHEN Status = "In-transit"     THEN "06.In-transit"
  WHEN Status = "Joined"         THEN "07.Joined"
  WHEN Status = "Dropout"        THEN "08.Dropout"
  WHEN Status = "Not Interested" THEN "09.Not Interested"
  WHEN Status = "Not Qualified"  THEN "10.Not Qualified"
  ELSE Status
END
```

✅ **Check:** drop a scorecard for each field on a blank page, with no date range set.

| Field | You should see |
| --- | --- |
| Total Leads | 21,771 |
| Unworked Leads | 10,263 |
| Contacted Leads | 11,508 (my tile shows 11,507 because its date range drops the one lead with no creation date) |
| Interested Leads | 2,067 |
| Qualified Leads | 713 |
| Joined Leads | 104 |
| Conversion % | 0.58% |
| Avg days to convert | 14 |

## Part 4: Build the report, section by section

Build top to bottom. Each section matches a screenshot in the [README](README.md).

### 4.1 Header

- **Rectangle** across the top, full width, fill `#0E5E5D`. Text: **META-CRM LEADS DASHBOARD**, white, bold, 32 px.
- **COMPANY LOGO** text, or your own logo, on the right.

### 4.2 Executive summary

- A **section tab**: a rounded rectangle in `#175DCC` with the white text **EXECUTIVE SUMMARY**, sitting on the top edge of a light grey bordered box.
- **2 controls**, styled navy: a **drop-down list** on `Status`, and a **Date range control**.
- **4 scorecards**:
  - **Total Leads**: fill `#19224D`, a bit bigger, with **sparkline** on (Chart type → Scorecard with sparkline, dimension `Youtube creation date`)
  - **Contacted Leads**, **Conversion %**, **Avg days to convert**: fill `#0E5E5D`
  - On each one: Setup → **Date range dimension** `Youtube creation date`, **Comparison date range → Previous period**, and turn on **Show absolute change**. That gives you "vs last week" once the report's default date range is set to the last 7 days.
- **Funnel chart** on the right (Add a chart → Funnel): no dimension, and 6 metrics in this order: Total Leads, Unworked Leads, Contacted Leads, Interested Leads, Qualified Leads, Joined Leads. Style: inverted triangle, teal to navy, labels showing percent and value.

### 4.3 Detailed summary

A second section tab, **DETAILED SUMMARY**, then:

**Lead performance matrix (owner → status → campaign).** Pivot table:
- Row dimensions: `Youtube Account Owner Name`, then `Status`, then `Youtube Campaign Names`. Turn on **Expand-collapse** so each owner opens up.
- Column dimension: `Youtube creation date`, type **ISO Year Week**, sorted descending, so the latest week comes first.
- Metric: Total Leads. Turn on **Show grand total**.

✅ **Check:** Riya Rao 6,313 · Diya Swain 3,960 · grand total 21,771.

**Lead acquisition and conversion trend (year → month).** Smoothed line chart:
- Dimension: `Youtube creation date` with **Drill down** on (Year → Month).
- Metrics: Total Leads (navy, area fill), Joined Leads (orange, dashed). Data labels on.

✅ **Check:** September 5,074 leads · July 4,954 · April 2,401 leads with **64** joined.

**Multi-dimension sourcing breakdown (owner → campaign).** Table:
- Dimensions: `Youtube Account Owner Name`, `Youtube Campaign Names`
- Metrics: Total Leads (lavender heatmap), Joined Leads (green heatmap). Sort by Total Leads, descending.

✅ **Check:** the top row is Sneha Kapoor with no campaign: 2,464 leads, 7 joined. The table has 97 rows.

**Pipeline stages (owner → campaign × stage).** Pivot table:
- Rows: `Youtube Account Owner Name`, `Youtube Campaign Names`
- Column: **Pipeline stage**
- Metric: **Record Count**, with row and column totals on.

✅ **Check:** 01.New Lead 3,724 · 02.Not Answered 6,539 · 07.Joined 104 · total 21,772 (Record Count includes the blank export row).

**Lead influx by weekday.** Line chart:
- Dimension: **Weekday**, sorted Sunday to Saturday (add a sort field `WEEKDAY(Youtube creation date)`, ascending).
- Metrics: Total Leads, Joined Leads, with the same colours as the trend chart.

✅ **Check:** Wednesday 5,063 · Monday 4,878 · Sunday 58 joined.

**Lead rank vs contacted.** Table:
- Dimension: `Rank`, sorted descending
- Metrics: Total Leads and Contacted Leads, each with **Comparison calculation → Percent of total**. Heatmap on both.

✅ **Check:** Rank 2 shows 42.82% of total leads and 36.6% of contacted.

### 4.4 Lead summary

- A section tab, **LEAD SUMMARY**.
- **Table: "Complete CRM lead dump"**: `Youtube Name`, `Status`, `Youtube creation date`, `Gender`, `Location`, `Age in Years`, `Call Disposition`. Teal header and 15 rows per page. This is where telecallers look up a single lead.

✅ **Final check:**

| Where | Number |
| --- | --- |
| Total Leads tile | 21,771 |
| Contacted Leads tile | 11,507 (11,508 without a date range) |
| Conversion % tile | 0.58% |
| Avg days to convert tile | 14 |
| Funnel bottom (Joined) | 104 |
| Trend chart, peak month | September, 5,074 |
| Rank table, rank 2 | 42.82% · 36.6% |

## Part 5 (optional): Practise the SQL in PostgreSQL

1. Install [PostgreSQL](https://www.postgresql.org/download/), which includes pgAdmin 4.
2. In pgAdmin, create a database `lernern_leads`, open the **Query Tool** and run [`sql/01_create_tables.sql`](sql/01_create_tables.sql). It creates one table, `leads`, with clean snake_case column names in the same order as the CSV.
3. Import the CSV: right-click `leads` → **Import/Export Data** → Import → choose the file → **Header: on** → OK.
4. Run [`sql/02_business_questions.sql`](sql/02_business_questions.sql) one query at a time (select it and press F5). Compare your output with the answers in the README.

---

<p align="center">Stuck? Message me on <a href="https://www.instagram.com/datadudeharsh/">Instagram @datadudeharsh</a>. Built by <b>Harsh Kumar</b>.</p>
