# Digital Media Content Performance & Audience Insights (Power BI)

A 6-page corporate BI dashboard (plus one drill-through page) built on the project's four PostgreSQL tables: `articles`, `page_views`, `readers`, `subscriptions`.

## What is in this folder
| Path | Purpose |
|---|---|
| `DigitalMediaAnalytics.pbip` | Open this in Power BI Desktop |
| `DigitalMediaAnalytics.SemanticModel/` | Data model in TMDL: tables, Power Query (PostgreSQL), relationships, 45 DAX measures |
| `DigitalMediaAnalytics.Report/` | Report in PBIR: 7 pages, 111 visuals, custom navy theme |
| `theme/DigitalMediaNavy.json` | Theme file (also embedded in the report) |
| `docs/DAX_Measures.md` | Every measure with its formula |
| `docs/Data_Model.md` | Star schema, relationships, data-quality handling |
| `docs/Validation.md` | Expected values for every measure, with a PostgreSQL query to cross-check each one |
| `screenshots/` | Put your screenshots here (see below) |

## Open it (first time)
1. Use a recent **Power BI Desktop** (Windows). If `.pbip` will not open, enable under File > Options > Preview features: *Power BI Project (.pbip) save option*, *Store semantic model using TMDL format* and *Store reports using enhanced metadata format (PBIR)*, then restart.
2. Double-click `DigitalMediaAnalytics.pbip`.
3. Home > Transform data > **Manage parameters**: set `ServerName` (default `localhost:5432`) and `DatabaseName` (default `digital_media_analytics`) to match your PostgreSQL.
4. Enter your PostgreSQL credentials when asked, then **Refresh**.
5. Open `docs/Validation.md` and compare the cards with the expected values (e.g. Total Page Views 1,345; Unique Readers 293; Flagged views 323; Unknown views 142).
6. Take screenshots of each page (View > Full screen, or Win+Shift+S) and save them in `screenshots/` as `01-executive-overview.png`, `02-content.png`, `03-audience.png`, `04-traffic.png`, `05-subscriptions.png`, `06-data-quality.png`.
7. File > Save as .pbix if you also want a single-file copy for sharing.

## Pages
1. **Executive Overview**: 6 KPI cards, monthly trend, views by category, reader type, Top 10 articles, category scorecard.
2. **Content Analytics**: category comparison, reading time by category, views vs reading time scatter, Top 15 articles table (right-click an article > Drill through > Article Detail).
3. **Audience Analytics**: registered vs anonymous, age group, Top 10 countries, reader engagement.
4. **Traffic Analytics**: referrer distribution, monthly views by source, direct vs search vs social trend, reading time by referrer.
5. **Subscription Analytics**: active vs inactive, plan types, payment methods, sign-up trend.
6. **Data Quality**: valid vs flagged views, by category and month, reader-ID completeness, rules.
7. **Article Detail** (hidden drill-through page).

Month, Category, Data Quality, Reader Type and Traffic Source slicers are synced across pages where they appear.

## Data-quality decisions
- 142 views with a blank `reader_id` are kept and counted as **Anonymous** (`ReaderSource` = "Unknown (no reader ID)").
- 323 views dated before the article's `publish_date` are flagged `Pre-Publication` in `page_views[QualityFlag]`, not deleted. Use the **Data Quality** slicer to view Valid and Flagged separately.
- `Anonymous Views` = anonymous-flagged readers (577) + blank reader IDs (142) = 719. `Unknown Views (No Reader ID)` shows the 142 on their own.
- 13 article titles repeat, so charts use `Article Label` (title + id).

## Design
Dark navy (#0A1A33) canvas, #11284B panels, blue accents, Segoe UI, no visual headers, consistent 1280x720 grid.

## Known limitations
- This project was generated without Power BI Desktop, so it has not been opened visually yet. Open it once, check each page, and fix any spacing or label tweaks you prefer.
- Expected values were computed from the project's CSV files, not the live PostgreSQL database. Re-run the queries in `docs/Validation.md` to confirm.
