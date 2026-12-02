# DAX Measures

All measures live in the `_Measures` table, grouped by display folder. Source of truth: `DigitalMediaAnalytics.SemanticModel/definition/tables/_Measures.tmdl`.

Calculated columns used by the measures:

| Table | Column | Logic |
|---|---|---|
| `articles` | `Article Label` | `articles[title] & " (#" & articles[id] & ")"` |
| `page_views` | `QualityFlag` | `IF(page_views[ViewDate] < RELATED(articles[publish_date]), "Pre-Publication", "Valid")` |
| `page_views` | `ReaderType` | `IF(ISBLANK(page_views[reader_id]), "Anonymous", IF(RELATED(readers[is_anonymous]), "Anonymous", "Registered"))` |
| `page_views` | `ReaderSource` | `IF(ISBLANK(page_views[reader_id]), "Unknown (no reader ID)", IF(RELATED(readers[is_anonymous]), "Anonymous (flagged)", "Registered"))` |
| `subscriptions` | `Status` | `IF(subscriptions[is_active], "Active", "Inactive")` |

## 1. Core

### Total Page Views
Every page view row, valid and flagged.

```dax
Total Page Views =
COUNTROWS(page_views)
```
Format: `#,0`

### Unique Readers
Distinct identified readers (blank reader IDs excluded).

```dax
Unique Readers =
DISTINCTCOUNTNOBLANK(page_views[reader_id])
```
Format: `#,0`

### Total Articles
Articles in current filter context (not date-filtered).

```dax
Total Articles =
COUNTROWS(articles)
```
Format: `#,0`

### Articles Viewed
Articles with at least one view in context.

```dax
Articles Viewed =
DISTINCTCOUNT(page_views[article_id])
```
Format: `#,0`

### Average Reading Time (sec)
Mean view_time in seconds.

```dax
Average Reading Time (sec) =
AVERAGE(page_views[view_time])
```
Format: `0.0`

### Avg Views per Article
Total views divided by articles viewed.

```dax
Avg Views per Article =
DIVIDE([Total Page Views], [Articles Viewed])
```
Format: `0.0`

## 2. Content

### Views by Category
Views, used on category axes (alias of Total Page Views for clear axis labels).

```dax
Views by Category =
[Total Page Views]
```
Format: `#,0`

### Category Share of Views %
Category share of views within current selection.

```dax
Category Share of Views % =
DIVIDE([Total Page Views], CALCULATE([Total Page Views], ALLSELECTED(articles[category])))
```
Format: `0.0%`

### Top Category
Category with the most views in context.

```dax
Top Category =
MAXX(TOPN(1, VALUES(articles[category]), [Total Page Views], DESC), articles[category])
```

### Article Rank
Rank by views (ties broken by article id). Drives Top-N visual filters.

```dax
Article Rank =
IF(ISBLANK([Total Page Views]), BLANK(),
	RANKX(ALLSELECTED(articles[Article Label]),
		CALCULATE([Total Page Views]) - CALCULATE(MAX(articles[id])) / 100000,
		, DESC, SKIP))
```
Format: `0`

## 3. Audience

### Anonymous Views
Anonymous-flagged readers plus all blank-reader-ID views.

```dax
Anonymous Views =
CALCULATE([Total Page Views], page_views[ReaderType] = "Anonymous")
```
Format: `#,0`

### Registered Reader Views
Views by registered (non-anonymous) readers.

```dax
Registered Reader Views =
CALCULATE([Total Page Views], page_views[ReaderType] = "Registered")
```
Format: `#,0`

### Unknown Views (No Reader ID)
Views whose reader_id is blank (retained, not deleted).

```dax
Unknown Views (No Reader ID) =
CALCULATE([Total Page Views], page_views[ReaderSource] = "Unknown (no reader ID)")
```
Format: `#,0`

### Anonymous Share %
Anonymous views as % of all views.

```dax
Anonymous Share % =
DIVIDE([Anonymous Views], [Total Page Views])
```
Format: `0.0%`

### Views by Country
Views, used on country axes (alias of Total Page Views).

```dax
Views by Country =
[Total Page Views]
```
Format: `#,0`

### Views by Country %
Country share of views within current selection.

```dax
Views by Country % =
DIVIDE([Total Page Views], CALCULATE([Total Page Views], ALLSELECTED(readers[country])))
```
Format: `0.0%`

### Country Rank
Rank of country by views; blank country excluded. Drives Top-10 filter.

```dax
Country Rank =
IF(ISBLANK(MAX(readers[country])), BLANK(),
	RANKX(FILTER(ALLSELECTED(readers[country]), NOT ISBLANK(readers[country])), [Total Page Views], , DESC, SKIP))
```
Format: `0`

### Top Country
Most-viewing country (identified readers).

```dax
Top Country =
MAXX(TOPN(1, FILTER(VALUES(readers[country]), NOT ISBLANK(readers[country])), [Total Page Views], DESC), readers[country])
```

### Reader Engagement
Average views per identified reader.

```dax
Reader Engagement =
DIVIDE(CALCULATE([Total Page Views], page_views[ReaderSource] <> "Unknown (no reader ID)"), [Unique Readers])
```
Format: `0.00`

### Avg Time per Reader (min)
Total reading minutes per identified reader.

```dax
Avg Time per Reader (min) =
DIVIDE(CALCULATE(SUM(page_views[view_time]), page_views[ReaderSource] <> "Unknown (no reader ID)"), [Unique Readers] * 60)
```
Format: `0.0`

## 4. Traffic & Time

### Monthly Views
Views, used on month axes (alias of Total Page Views).

```dax
Monthly Views =
[Total Page Views]
```
Format: `#,0`

### Avg Monthly Views
Average views across months that have data.

```dax
Avg Monthly Views =
AVERAGEX(VALUES('Date'[Year Month Sort]), [Total Page Views])
```
Format: `#,0`

### MoM Growth %
Month-over-month change in views.

```dax
MoM Growth % =
VAR cur = [Total Page Views]
VAR prev = CALCULATE([Total Page Views], DATEADD('Date'[Date], -1, MONTH))
RETURN IF(ISBLANK(prev), BLANK(), DIVIDE(cur - prev, prev))
```
Format: `0.0%`

### Direct Views
Views from direct traffic.

```dax
Direct Views =
CALCULATE([Total Page Views], page_views[referrer] = "direct")
```
Format: `#,0`

### Search Views
Views from search.

```dax
Search Views =
CALCULATE([Total Page Views], page_views[referrer] = "search")
```
Format: `#,0`

### Social Views
Views from social media.

```dax
Social Views =
CALCULATE([Total Page Views], page_views[referrer] = "social_media")
```
Format: `#,0`

### Email Views
Views from email.

```dax
Email Views =
CALCULATE([Total Page Views], page_views[referrer] = "email")
```
Format: `#,0`

### Referral Views
Views from referral sites.

```dax
Referral Views =
CALCULATE([Total Page Views], page_views[referrer] = "referral")
```
Format: `#,0`

### Direct Share %
Direct share of views.

```dax
Direct Share % =
DIVIDE([Direct Views], [Total Page Views])
```
Format: `0.0%`

### Search Share %
Search share of views.

```dax
Search Share % =
DIVIDE([Search Views], [Total Page Views])
```
Format: `0.0%`

### Social Share %
Social share of views.

```dax
Social Share % =
DIVIDE([Social Views], [Total Page Views])
```
Format: `0.0%`

### Email Share %
Email share of views.

```dax
Email Share % =
DIVIDE([Email Views], [Total Page Views])
```
Format: `0.0%`

### Referral Share %
Referral share of views.

```dax
Referral Share % =
DIVIDE([Referral Views], [Total Page Views])
```
Format: `0.0%`

### Top Referrer
Traffic source with the most views.

```dax
Top Referrer =
MAXX(TOPN(1, VALUES(page_views[referrer]), [Total Page Views], DESC), page_views[referrer])
```

## 5. Subscriptions

### Subscription Count
All subscriptions in context.

```dax
Subscription Count =
COUNTROWS(subscriptions)
```
Format: `#,0`

### Active Subscriptions
Subscriptions with is_active = TRUE.

```dax
Active Subscriptions =
CALCULATE([Subscription Count], subscriptions[is_active] = TRUE())
```
Format: `#,0`

### Inactive Subscriptions
Subscriptions with is_active = FALSE.

```dax
Inactive Subscriptions =
CALCULATE([Subscription Count], subscriptions[is_active] = FALSE())
```
Format: `#,0`

### Active Rate %
Active share of all subscriptions.

```dax
Active Rate % =
DIVIDE([Active Subscriptions], [Subscription Count])
```
Format: `0.0%`

### Subscription Rate
Subscriptions divided by readers in context.

```dax
Subscription Rate =
DIVIDE([Subscription Count], COUNTROWS(readers))
```
Format: `0.0%`

### Annual Plan Share %
Annual plans as % of subscriptions.

```dax
Annual Plan Share % =
DIVIDE(CALCULATE([Subscription Count], subscriptions[subscription_type] = "annual"), [Subscription Count])
```
Format: `0.0%`

### Subscriptions by Month
Subscriptions by sign-up month (uses inactive Date relationship).

```dax
Subscriptions by Month =
CALCULATE([Subscription Count], USERELATIONSHIP('Date'[Date], subscriptions[SubscriptionDate]))
```
Format: `#,0`

## 6. Data Quality

### Valid Views
Views on or after article publication date.

```dax
Valid Views =
CALCULATE([Total Page Views], page_views[QualityFlag] = "Valid")
```
Format: `#,0`

### Flagged Views (Pre-Publication)
Views dated before the article's publish_date.

```dax
Flagged Views (Pre-Publication) =
CALCULATE([Total Page Views], page_views[QualityFlag] = "Pre-Publication")
```
Format: `#,0`

### Flagged View %
Flagged views as % of all views.

```dax
Flagged View % =
DIVIDE([Flagged Views (Pre-Publication)], [Total Page Views])
```
Format: `0.0%`

### Valid View %
Valid views as % of all views.

```dax
Valid View % =
DIVIDE([Valid Views], [Total Page Views])
```
Format: `0.0%`

## Notes
- `Views by Category`, `Views by Country` and `Monthly Views` equal `[Total Page Views]`; they exist so chart axes read clearly. The grouping comes from the dimension on the axis.
- `Subscriptions by Month` uses `USERELATIONSHIP` because Date to subscriptions is inactive, so the Date slicer never silently filters subscription KPIs.
- Rank measures (`Article Rank`, `Country Rank`) power the Top-N visual filters.
