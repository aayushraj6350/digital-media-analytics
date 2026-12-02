# Digital Media Content Performance & Audience Insights

An end-to-end data analytics portfolio project exploring digital media performance across **content, audience behaviour, traffic acquisition, subscriptions, and data quality** using Python, SQL, and Power BI.

The project combines article, page-view, reader, and subscription data to turn raw activity records into business-focused insights through exploratory analysis, SQL queries, and an interactive Power BI report.

<p align="center">
  <img src="assets/dashboard/executive-overview.png" alt="Power BI Executive Overview dashboard" width="100%">
</p>

## Table of Contents

- [Project Overview](#project-overview)
- [Business Questions](#business-questions)
- [Tools and Technologies](#tools-and-technologies)
- [Dataset](#dataset)
- [Key Findings](#key-findings)
- [Power BI Dashboard](#power-bi-dashboard)
- [Data Quality and Validation](#data-quality-and-validation)
- [Repository Structure](#repository-structure)
- [Getting Started](#getting-started)
- [Skills Demonstrated](#skills-demonstrated)

## Project Overview

Digital media teams need to understand more than total page views. They need to identify which content attracts attention, how different audience segments behave, which channels bring visitors, how subscriptions perform, and whether the underlying data is reliable.

This project explores those questions across four related datasets and presents the analysis in a multi-page Power BI report.

**Analysis period shown in the dashboard:** January–December 2023.

> **Data note:** This repository uses sample/dummy data for portfolio and analytical demonstration. The figures and insights below describe this dataset and should not be interpreted as actual business performance.

## Business Questions

- Which article categories and individual articles attract the most views?
- How does page-view activity change month by month?
- Which traffic sources contribute the most visits?
- How do reading patterns vary across age groups and reader types?
- Which countries contribute the most identified-reader views?
- What is the mix of subscription plans, payment methods, and active subscriptions?
- Are there data-quality issues that should be visible to report users?

## Tools and Technologies

| Tool | Purpose |
|---|---|
| Python | Data loading, validation, and exploratory data analysis |
| Pandas | Data manipulation, joins, grouping, and aggregation |
| SQL | Analytical queries in `sql/digital_media_analysis.sql` |
| Power BI | Interactive dashboards, KPIs, slicers, and drill-through |
| Jupyter Notebook | Reproducible, documented analysis |

## Dataset

The `data/` directory contains four CSV files:

| File | Description |
|---|---|
| `articles.csv` | Article metadata, including category and publication date |
| `page_views.csv` | Page-view activity, including article, reader, view date, reading time, and referrer |
| `readers.csv` | Reader attributes such as age group and country |
| `subscriptions.csv` | Subscription details such as plan type, payment method, status, and dates |

The notebook loads and analyses these datasets, joining related records where required.

## Key Findings

The following findings are based on the current sample dataset and the outputs in the Python notebook and Power BI report.

### Overall activity

- **1,345** total page views across **100** articles.
- **293** unique readers are reported in the Power BI overview.
- Average reading time is approximately **150.8 seconds**.

### Content performance

- **Technology** is the leading category with **516 views**, followed by **health (499)**, **finance (243)**, and **lifestyle (87)**.
- The highest article-level view count is **30 views**, shared by *Report* and *Marketing Film*.
- Technology has the highest average reading time among categories in the notebook analysis, at approximately **153.1 seconds**.

### Traffic acquisition

- **Direct** is the largest traffic source with **526 views** (approximately **39.1%** of all page views).
- Other sources: **search (306)**, **social media (255)**, **email (152)**, and **referral (106)**.

### Audience behaviour

- The **18–24** age group contributes the highest identified-reader view count (**416**), followed by **25–34 (277)** and **35–44 (213)**.
- Among identified-reader views, the **United States (100)**, **Turkey (90)**, and **United Kingdom (61)** are the top three countries in the notebook output.
- The Power BI overview reports **293 unique readers** and an anonymous-view share of approximately **53.5%**.

### Subscription performance

- **77** subscriptions are present: **62 active** and **15 inactive**.
- The active subscription rate is approximately **80.5%**.
- The dataset contains **52 monthly** and **25 annual** subscriptions.
- **Credit card (42)** is the most frequently recorded payment method, followed by **bank transfer (18)** and **PayPal (17)**.

## Power BI Dashboard

The Power BI report is organised into seven pages. Select a screenshot to view the corresponding dashboard page in the repository.

### 1. Executive Overview

High-level KPIs and trends covering page views, unique readers, articles, reading time, subscriptions, monthly activity, category performance, and top articles.

![Executive Overview](assets/dashboard/executive-overview.png)

### 2. Content Analytics

Compares article categories, average reading time, and content engagement, with a ranked article table for deeper exploration.

![Content Analytics](assets/dashboard/content-analytics.png)

### 3. Audience Analytics

Explores reader types, age-group distribution, country-level views, and reader engagement.

![Audience Analytics](assets/dashboard/audience-analytics.png)

### 4. Traffic Analytics

Analyses traffic-source share, referrer distribution, monthly channel trends, and reading time by referrer.

![Traffic Analytics](assets/dashboard/traffic-analytics.png)

### 5. Subscription Analytics

Tracks active and inactive subscriptions, plan mix, payment methods, sign-up trends, and active rate by payment method.

![Subscription Analytics](assets/dashboard/subscription-analytics.png)

### 6. Data Quality

Makes data-quality rules visible in the report, including valid versus pre-publication flagged views and reader-ID completeness.

![Data Quality](assets/dashboard/data-quality.png)

### 7. Article Detail

Provides an article-level drill-through view with page views, article rank, average reading time, monthly views, traffic-source breakdown, and audience distribution.

![Article Detail](assets/dashboard/article-detail.png)

## Data Quality and Validation

The notebook includes validation checks across the related datasets.

| Validation check | Result |
|---|---:|
| Invalid article IDs in page views | 0 |
| Missing or unmatched reader IDs in page views | 142 |
| Invalid reader IDs in subscriptions | 0 |
| Non-positive reading-time values | 0 |

The Power BI report also identifies **323 pre-publication views** where the view date is earlier than the article's publication date. These records are flagged and retained for analysis rather than silently deleted.

This distinction helps report users separate valid activity from records that require investigation.

## Repository Structure

```text
digital-media-analytics/
├── assets/
│   └── dashboard/
│       ├── executive-overview.png
│       ├── content-analytics.png
│       ├── audience-analytics.png
│       ├── traffic-analytics.png
│       ├── subscription-analytics.png
│       ├── data-quality.png
│       └── article-detail.png
├── data/
│   ├── articles.csv
│   ├── page_views.csv
│   ├── readers.csv
│   └── subscriptions.csv
├── files/
│   └── Power BI project, semantic model, documentation, and supporting files
├── sql/
│   └── digital_media_analysis.sql
├── 01_Data_Cleaning_EDA.ipynb
└── README.md
```

## Getting Started

### 1. Clone the repository

```bash
git clone https://github.com/aayushraj6350/digital-media-analytics.git
cd digital-media-analytics
```

### 2. Create and activate a Python environment

```bash
python -m venv .venv
```

**Windows PowerShell**

```powershell
.\.venv\Scripts\Activate.ps1
```

### 3. Install the Python dependencies

```bash
pip install pandas jupyter
```

### 4. Run the notebook

Open `01_Data_Cleaning_EDA.ipynb` in Jupyter Notebook or VS Code and run the cells. Run it from the project root so the relative paths to the `data/` directory resolve correctly.

### 5. Explore SQL and Power BI

- Open `sql/digital_media_analysis.sql` in a compatible SQL editor to review the analytical queries.
- Open the Power BI project/report files in the `files/` directory using Power BI Desktop. Refer to the accompanying documentation in that folder for model and report details.

## Skills Demonstrated

- Data loading, preparation, and analysis with Python and Pandas
- Exploratory data analysis (EDA)
- Data validation and quality checks
- Relational analysis across multiple datasets
- SQL-based analytical querying
- KPI definition and business-focused reporting
- Power BI dashboard development and interactive filtering
- Drill-through reporting and insight communication

## Author

**Aayush Raj**

- GitHub: [@aayushraj6350](https://github.com/aayushraj6350)
- Project: [Digital Media Analytics](https://github.com/aayushraj6350/digital-media-analytics)

---

*Created as a data analytics portfolio project.*
