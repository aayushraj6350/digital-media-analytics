# Measure Validation

**How validated:** I had no live PostgreSQL connection in this environment, so every expected value below was computed independently in Python from the project's CSV extracts (`data/*.csv`) using the same business rules as the DAX. After loading in Power BI, run the SQL column in PostgreSQL and compare it with the card or table in the report. All three should match.

| Measure | Expected value | PostgreSQL check |
|---|---|---|
| Total Page Views | **1345** | `SELECT COUNT(*) FROM page_views;` |
| Unique Readers | **293** | `SELECT COUNT(DISTINCT reader_id) FROM page_views;` |
| Total Articles | **100** | `SELECT COUNT(*) FROM articles;` |
| Articles Viewed | **100** | `SELECT COUNT(DISTINCT article_id) FROM page_views;` |
| Average Reading Time (sec) | **150.75** | `SELECT ROUND(AVG(view_time),2) FROM page_views;` |
| Avg Views per Article | **13.45** | `SELECT ROUND(COUNT(*)::numeric/COUNT(DISTINCT article_id),2) FROM page_views;` |
| Top Category | **technology** | `SELECT a.category,COUNT(*) FROM page_views pv JOIN articles a ON a.id=pv.article_id GROUP BY 1 ORDER BY 2 DESC LIMIT 1;` |
| Anonymous Views | **719** | `SELECT COUNT(*) FROM page_views pv LEFT JOIN readers r ON r.id=pv.reader_id WHERE pv.reader_id IS NULL OR r.is_anonymous;` |
| Registered Reader Views | **626** | `SELECT COUNT(*) FROM page_views pv JOIN readers r ON r.id=pv.reader_id WHERE NOT r.is_anonymous;` |
| Unknown Views (No Reader ID) | **142** | `SELECT COUNT(*) FROM page_views WHERE reader_id IS NULL;` |
| Anonymous Share % | **53.46** | `-- Anonymous Views / Total Page Views * 100` |
| Top Country | **United States** | `SELECT r.country,COUNT(*) FROM page_views pv JOIN readers r ON r.id=pv.reader_id GROUP BY 1 ORDER BY 2 DESC LIMIT 1;` |
| Reader Engagement | **4.11** | `SELECT ROUND(COUNT(*)::numeric/COUNT(DISTINCT reader_id),2) FROM page_views WHERE reader_id IS NOT NULL;` |
| Avg Time per Reader (min) | **10.33** | `SELECT ROUND(SUM(view_time)/COUNT(DISTINCT reader_id)/60,2) FROM page_views WHERE reader_id IS NOT NULL;` |
| Avg Monthly Views | **112.1** | `SELECT ROUND(AVG(c),1) FROM (SELECT COUNT(*) c FROM page_views GROUP BY date_trunc('month',view_date)) t;` |
| Direct Views | **526** | `SELECT COUNT(*) FROM page_views WHERE referrer='direct';` |
| Search Views | **306** | `SELECT COUNT(*) FROM page_views WHERE referrer='search';` |
| Social Views | **255** | `SELECT COUNT(*) FROM page_views WHERE referrer='social_media';` |
| Email Views | **152** | `SELECT COUNT(*) FROM page_views WHERE referrer='email';` |
| Referral Views | **106** | `SELECT COUNT(*) FROM page_views WHERE referrer='referral';` |
| Direct Share % | **39.11** | `-- direct views / total * 100` |
| Search Share % | **22.75** | `-- search views / total * 100` |
| Social Share % | **18.96** | `-- social_media views / total * 100` |
| Email Share % | **11.3** | `-- email views / total * 100` |
| Referral Share % | **7.88** | `-- referral views / total * 100` |
| Top Referrer | **direct** | `SELECT referrer,COUNT(*) FROM page_views GROUP BY 1 ORDER BY 2 DESC LIMIT 1;` |
| Subscription Count | **77** | `SELECT COUNT(*) FROM subscriptions;` |
| Active Subscriptions | **62** | `SELECT COUNT(*) FROM subscriptions WHERE is_active;` |
| Inactive Subscriptions | **15** | `SELECT COUNT(*) FROM subscriptions WHERE NOT is_active;` |
| Active Rate % | **80.52** | `-- Active / Subscription Count * 100` |
| Subscription Rate | **25.67** | `SELECT ROUND(100.0*(SELECT COUNT(*) FROM subscriptions)/(SELECT COUNT(*) FROM readers),2);` |
| Annual Plan Share % | **32.47** | `SELECT ROUND(100.0*COUNT(*) FILTER (WHERE subscription_type='annual')/COUNT(*),2) FROM subscriptions;` |
| Valid Views | **1022** | `SELECT COUNT(*) FROM page_views pv JOIN articles a ON a.id=pv.article_id WHERE pv.view_date::date >= a.publish_date;` |
| Flagged Views (Pre-Publication) | **323** | `SELECT COUNT(*) FROM page_views pv JOIN articles a ON a.id=pv.article_id WHERE pv.view_date::date < a.publish_date;` |
| Flagged View % | **24.01** | `-- Flagged Views / Total Page Views * 100` |

Measures not listed (`Views by Category`, `Views by Country`, `Monthly Views`) equal Total Page Views; `Article Rank`, `Country Rank`, `Category Share of Views %`, `Views by Country %`, `MoM Growth %` and `Subscriptions by Month` are validated through the breakdowns below.

## Breakdown checks (compare with chart values)

**Views by category**

| category   |   Views |   AvgSec |
|:-----------|--------:|---------:|
| finance    |     243 |    145.6 |
| health     |     499 |    149.8 |
| lifestyle  |      87 |    151.6 |
| technology |     516 |    153.9 |

**Views by referrer**

| referrer     |   Views |   AvgSec |
|:-------------|--------:|---------:|
| direct       |     526 |    151.3 |
| email        |     152 |    149.3 |
| referral     |     106 |    143.3 |
| search       |     306 |    151.6 |
| social_media |     255 |    152.7 |

**Top 5 countries (identified)**

| country        |   Views |
|:---------------|--------:|
| United States  |     100 |
| Turkey         |      90 |
| United Kingdom |      61 |
| India          |      57 |
| Australia      |      55 |

**Monthly views**

| Month   |   Views |
|:--------|--------:|
| 2023-01 |     119 |
| 2023-02 |     107 |
| 2023-03 |     106 |
| 2023-04 |     117 |
| 2023-05 |     119 |
| 2023-06 |     116 |
| 2023-07 |     112 |
| 2023-08 |     127 |
| 2023-09 |     100 |
| 2023-10 |     109 |
| 2023-11 |     113 |
| 2023-12 |     100 |

**Subscriptions by type**

| type    |   Count |
|:--------|--------:|
| monthly |      52 |
| annual  |      25 |

**Payment methods**

| method        |   Count |
|:--------------|--------:|
| credit_card   |      42 |
| bank_transfer |      18 |
| paypal        |      17 |

**Subscriptions by month**

| Month   |   Count |
|:--------|--------:|
| 2023-01 |       6 |
| 2023-02 |       7 |
| 2023-03 |       6 |
| 2023-04 |       5 |
| 2023-05 |       6 |
| 2023-06 |       9 |
| 2023-07 |       8 |
| 2023-08 |       5 |
| 2023-09 |       6 |
| 2023-10 |      10 |
| 2023-11 |       2 |
| 2023-12 |       7 |

**Reader source**

| source                 |   Views |
|:-----------------------|--------:|
| Registered             |     626 |
| Anonymous (flagged)    |     577 |
| Unknown (no reader ID) |     142 |

**Top 10 articles by id (views)**: #29=30, #5=30, #36=29, #28=29, #61=29, #81=28, #43=28, #54=28, #11=27, #38=27
