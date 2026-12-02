# Data Model

Star schema: one Date dimension and two dimensions (articles, readers) around two fact tables (page_views, subscriptions).

```
 articles ──1:*──┐
                 ├── page_views ──*:1── Date  (active)
 readers  ──1:*──┤
                 └── subscriptions ──*:1── Date (inactive, USERELATIONSHIP)
```

## Relationships

| From (many) | To (one) | Active | Direction |
|---|---|---|---|
| `page_views.article_id` | `articles.id` | Yes | Single (dimension to fact) |
| `page_views.reader_id` | `readers.id` | Yes | Single (dimension to fact) |
| `subscriptions.reader_id` | `readers.id` | Yes | Single (dimension to fact) |
| `page_views.ViewDate` | `Date.Date` | Yes | Single (dimension to fact) |
| `subscriptions.SubscriptionDate` | `Date.Date` | No | Single (dimension to fact) |

## Tables

### articles
Imported from PostgreSQL `public.articles`.

| Column | Type | Notes |
|---|---|---|
| `id` | int64 |  |
| `title` | string |  |
| `publish_date` | dateTime |  |
| `category` | string |  |
| `Article Label` | string | Calculated column |

### readers
Imported from PostgreSQL `public.readers`.

| Column | Type | Notes |
|---|---|---|
| `id` | int64 |  |
| `is_anonymous` | boolean |  |
| `age_group` | string |  |
| `country` | string |  |

### page_views
Imported from PostgreSQL `public.page_views`.

| Column | Type | Notes |
|---|---|---|
| `id` | int64 |  |
| `article_id` | int64 |  |
| `reader_id` | int64 |  |
| `view_time` | double |  |
| `referrer` | string |  |
| `view_date` | dateTime |  |
| `ViewDate` | dateTime | Derived in Power Query: date-only of the timestamp |
| `QualityFlag` | string | Calculated column |
| `ReaderType` | string | Calculated column |
| `ReaderSource` | string | Calculated column |

### subscriptions
Imported from PostgreSQL `public.subscriptions`.

| Column | Type | Notes |
|---|---|---|
| `id` | int64 |  |
| `reader_id` | int64 |  |
| `subscription_date` | dateTime |  |
| `subscription_type` | string |  |
| `is_active` | boolean |  |
| `renewal_date` | dateTime |  |
| `payment_method` | string |  |
| `SubscriptionDate` | dateTime | Derived in Power Query: date-only of the timestamp |
| `Status` | string | Calculated column |

### Date
Calculated table (CALENDAR over the min/max of ViewDate and SubscriptionDate, full years). Columns: Date, Year, Month Number, Month, Month Year (sorted by Year Month Sort), Year Month Sort, Quarter, Day Name, Day of Week Number. Marked as the date table via `dataCategory: Time` and `isKey` on Date.

### _Measures
Holds all DAX measures (see DAX_Measures.md).

## Data quality handling
- **Blank reader_id (142 views)** are kept. `ReaderType` = Anonymous and `ReaderSource` = Unknown (no reader ID). In reader-based visuals (age group, country) they appear as blank and the charts exclude them, with the chart title saying so.
- **Pre-publication views (323)** are flagged in `page_views[QualityFlag]`. Nothing is deleted. The Data Quality slicer (synced across pages) isolates Valid or Pre-Publication views.
- Original columns (`view_date`, `reader_id`, ...) are untouched. Only additive columns were created.
- 13 article titles are duplicated, so visuals use `articles[Article Label]` (title + id).

## Connection
Power Query parameters `ServerName` (default `localhost:5432`) and `DatabaseName` (default `digital_media_analytics`). Change them under Transform data, Manage Parameters.
