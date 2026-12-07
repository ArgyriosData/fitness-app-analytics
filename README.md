# Fitness App Product & Business Analytics

## Project Overview

This project explores product and business analytics for a fictional fitness application using synthetic data.

The project demonstrates an end-to-end analytics workflow, from data ingestion and database creation to SQL analysis and interactive business intelligence dashboards.

The analysis covers user acquisition, activation, engagement, retention, workout behaviour, subscriptions and revenue.

## Datasets

The project uses five interconnected synthetic datasets:

| Dataset | Description |
|---|---|
| `users.csv` | User profiles and acquisition information |
| `events.csv` | Application events and user activity |
| `workouts.csv` | Workout sessions and activity information |
| `subscriptions.csv` | Subscription plans and lifecycle information |
| `payments.csv` | Payment transactions and revenue information |

## Technology Stack

- **Python:** Database creation and CSV data ingestion.
- **Pandas:** Data handling and preparation.
- **DuckDB:** Local analytical database.
- **SQL:** Data exploration, transformation and metric calculation.
- **Apache Superset:** Interactive dashboards and data visualisation.

## Project Structure

```text
fitness-app-analytics/
├── data/                 # Synthetic CSV datasets
├── scripts/              # Python database creation script
├── queries/                  # SQL queries organised by dashboard
│   ├── 01_product_overview/
│   ├── 02_user_engagement/
│   ├── 03_monetisation/
│   └── 04_acquisition_growth/
├── screenshots/          # Dashboard screenshots
├── README.md
└── .gitignore
```

## Dashboards

### 1. Fitness App — Product Overview

![Product Overview A](screenshots/01_product_overview_a.png)

![Product Overview B](screenshots/01_product_overview_b.png)

### 2. Fitness App — User Engagement & Behaviour

![User Engagement A](screenshots/02_user_engagement_a.png)

![User Engagement B](screenshots/02_user_engagement_b.png)

### 3. Fitness App — Monetisation & Revenue

![Monetisation & Revenue](screenshots/03_monetisation.png)

### 4. Fitness App — Acquisition & Growth

![Acquisition & Growth](screenshots/04_acquisition_growth.png)
