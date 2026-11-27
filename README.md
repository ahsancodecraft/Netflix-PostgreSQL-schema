# Netflix Relational Database Architecture (PostgreSQL 16)

![PostgreSQL](https://img.shields.io/badge/PostgreSQL-16-336791?style=flat-square&logo=postgresql&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-DDL%20%2F%20DML-CC2927?style=flat-square)
![Normalization](https://img.shields.io/badge/Schema%20Design-3NF%20Normalized-2EA44F?style=flat-square)
![Data Integrity](https://img.shields.io/badge/Constraints-ACID%20%26%20Referential-0969DA?style=flat-square)

A production-grade, **Third Normal Form (3NF)** relational database schema engineered in **PostgreSQL 16** for a scalable video streaming platform modeled after Netflix. The architecture covers end-to-end streaming domain workflows including tiered subscription billing, multi-profile household management with parental controls, normalized many-to-many content categorization, multi-season episode hierarchies, personal watchlists, and second-level playback telemetry.

---

## Entity-Relationship Diagram (ERD)

![Netflix Relational Database ERD](netflix_erd.png)

---

## Database Schema Architecture (10 Tables)

The database (`netflix_erd_db`) is structured into four logical domains to separate billing, identity, catalog metadata, and user playback state:

| Domain | Table Name | Key Constraints & Indexes | Architectural Role |
| :--- | :--- | :--- | :--- |
| **Accounts & Billing** | `users` | `PK (user_id)`, `UNIQUE (email)`, `TIMESTAMPTZ` | Core authentication entity storing user credentials (`Argon2id` hashes), region metadata, and UTC registration timestamps. |
| | `subscription_plans` | `PK (plan_id)`, `UNIQUE (name)`, `NUMERIC(10,2)` | Defines commercial subscription tiers (`Mobile`, `Basic`, `Standard`, `Premium`), pricing, stream resolution, and concurrent screen limits. |
| | `subscriptions` | `PK (sub_id)`, `FK (user_id, plan_id)`, `CHECK` | Tracks user billing lifecycles (`ACTIVE`, `EXPIRED`, `CANCELLED`), plan upgrades, and date validity (`end_date >= start_date`). |
| **Identity & Controls** | `profiles` | `PK (profile_id)`, `FK (user_id)` | Enables multi-user household profiles with dedicated Kids UI flags (`is_kids`) and age-based content filtering (`maturity_level`). |
| **Catalog & Taxonomy** | `contents` | `PK (content_id)`, `CHECK (content_type)` | Unified catalog storing both standalone `MOVIE` titles and parent `SERIES` records with release years, runtimes, and maturity ratings. |
| | `genres` | `PK (genre_id)`, `UNIQUE (name)` | Master lookup table of content genres (`Action`, `Sci-Fi`, `Drama`, `Animation`, etc.) to prevent string duplication. |
| | `content_genres` | `PK/FK (content_id, genre_id)` | Junction table resolving the **Many-to-Many (M:N)** relationship between titles and genres. |
| | `episodes` | `PK (episode_id)`, `FK (content_id)`, `UNIQUE (content_id, season_number, episode_number)` | Models hierarchical season/episode structures exclusively for series content while preventing duplicate episode numbering per season. |
| **Engagement & Telemetry** | `watchlist` | `PK/FK (profile_id, content_id)` | Many-to-many bridge storing profile-specific saved titles ("My List"). |
| | `watch_history` | `PK/FK (profile_id, content_id)` | Tracks granular playback progress (`watched_seconds`) and completion status (`is_completed`) to power "Continue Watching" feeds. |

---

## Key Database Engineering & Integrity Decisions

* **Strategic Referential Integrity (`CASCADE` vs. `RESTRICT`):**
  * `ON DELETE CASCADE` is enforced on `profiles(user_id)` and `subscriptions(user_id)` so deleting a user account cleanly removes dependent child records without leaving orphaned rows.
  * `ON DELETE RESTRICT` is enforced on `subscriptions(plan_id)` to prevent accidental deletion of active commercial subscription tiers tied to customer billing records.
* **Composite Unique Keys for Content Hierarchy:**
  * In `episodes`, `(content_id, season_number, episode_number)` enforces uniqueness across a show's season structure while maintaining a clean surrogate `episode_id` primary key for fast indexing.
* **Domain-Level Validation Guardrails:**
  * **Exact Monetary Precision:** `NUMERIC(10,2)` is used for `subscription_plans.price` with `CHECK (price >= 0)` to eliminate floating-point rounding inaccuracies.
  * **State & Date Enforcement:** `CHECK` constraints restrict `status` and `content_type` to valid domain enums and guarantee subscription end dates never precede start dates.
  * **Timezone-Aware Auditing:** `TIMESTAMPTZ NOT NULL DEFAULT NOW()` stores timestamps in UTC for consistent cross-region behavior.

---

## Analytical & Operational SQL Queries

Once the schema and seed data are loaded, the following queries demonstrate relational joins, aggregation, and business logic across the dataset:

### 1. Continue Watching Feed with Completion Percentage
```sql
SELECT 
    p.name AS profile_name,
    c.title,
    ROUND((wh.watched_seconds / 60.0), 1) AS watched_mins,
    c.duration_mins AS total_mins,
    ROUND(((wh.watched_seconds / 60.0) / c.duration_mins) * 100, 1) AS progress_pct
FROM watch_history wh
JOIN profiles p ON wh.profile_id = p.profile_id
JOIN contents c ON wh.content_id = c.content_id
WHERE wh.is_completed = FALSE 
  AND c.duration_mins IS NOT NULL
ORDER BY p.profile_name, progress_pct DESC;
```

### 2. Active Monthly Recurring Revenue (MRR) by Subscription Tier
```sql
SELECT 
    sp.name AS plan_name,
    COUNT(s.sub_id) AS active_subscribers,
    SUM(sp.price) AS total_revenue
FROM subscriptions s
JOIN subscription_plans sp ON s.plan_id = sp.plan_id
WHERE s.status = 'ACTIVE'
GROUP BY sp.name
ORDER BY total_revenue DESC;
```

### 3. Genre Distribution Across Catalog
```sql
SELECT 
    g.name AS genre,
    COUNT(cg.content_id) AS total_titles
FROM genres g
LEFT JOIN content_genres cg ON g.genre_id = cg.genre_id
GROUP BY g.name
ORDER BY total_titles DESC, g.name ASC;
```

---

## Repository Structure

```text
netflix-postgresql-schema/
├── netflix_erd.png    # Complete Entity-Relationship Diagram
├── schema.sql         # Normalized 10-table DDL (Tables, Keys, Constraints)
├── seed_data.sql      # Realistic multi-region & multi-profile test dataset
└── README.md          # Architectural documentation & analytical queries
```

---

## Local Setup & Reproduction

1. **Clone the repository**
   ```bash
   git clone [https://github.com/ahsancodecraft/netflix-postgresql-schema.git](https://github.com/ahsancodecraft/netflix-postgresql-schema.git)
   cd netflix-postgresql-schema
   ```

2. **Create the PostgreSQL database**
   ```bash
   psql -U postgres -c "CREATE DATABASE netflix_erd_db;"
   ```

3. **Apply the schema DDL**
   ```bash
   psql -U postgres -d netflix_erd_db -f schema.sql
   ```

4. **Load the sample dataset**
   ```bash
   psql -U postgres -d netflix_erd_db -f seed_data.sql
   ```

---

## Author

**Muhammad Ahsan** — Backend & Database Developer  
- GitHub: [@ahsancodecraft](https://github.com/ahsancodecraft)  
- LinkedIn: [Muhammad Ahsan](https://www.linkedin.com/in/muhammad-ahsan-4433031aa)