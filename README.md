\# 📊 India Digital Payments Market Analysis (2024–2026)



> Analysing UPI growth, seasonal patterns, ticket size trends, and competitive dynamics using official RBI government data and Google Trends.



\---



\## 🧭 Business Problem



India's UPI ecosystem processed over \*\*4.34 billion transactions\*\* in 26 months — but raw transaction counts don't tell the full story. This project answers:



\- Is UPI still growing, or is it plateauing?

\- Are Indians using UPI for larger or smaller payments over time?

\- Which months and quarters drive peak volumes?

\- What happened to the broader UPI market when RBI restricted Paytm Payments Bank in January 2024?



\---



\## 📁 Project Structure



```

upi\_payments\_analysis/

├── data/

│   ├── raw/              ← 26 RBI Excel files (Jan 2024 – Feb 2026)

│   └── processed/

├── notebooks/

│   ├── 01\_data\_collection.ipynb

│   ├── 02\_sql\_analysis.ipynb

│   ├── 03\_visualizations.ipynb

│   └── 04\_google\_trends.ipynb

├── sql/

│   └── upi\_queries.sql   ← All 8 documented SQL queries

├── outputs/              ← 9 chart PNGs

└── README.md

```



\---



\## 📦 Data Sources



| Source | Details |

|--------|---------|

| \*\*RBI Payment System Indicators\*\* | 26 monthly Excel files, Jan 2024 – Feb 2026 |

| \*\*Google Trends (pytrends)\*\* | Weekly search interest for PhonePe, Google Pay, Paytm, CRED across India |



RBI data is extracted from row 29 (`2.6 UPI @`) of each monthly release.  

All data is loaded into a local \*\*PostgreSQL\*\* database (`upi\_analysis`).



\---



\## 🗄️ Database Schema



\*\*Table: `upi\_monthly`\*\* — 26 rows of clean RBI data



| Column | Type | Description |

|--------|------|-------------|

| `month` | TEXT | Month label (e.g. `Jan-2024`) |

| `volume\_lakh` | DOUBLE PRECISION | Number of UPI transactions (in lakh) |

| `value\_crore` | DOUBLE PRECISION | Total transaction value (in crore ₹) |



\*\*Table: `upi\_trends`\*\* — RBI data merged with Google Trends



| Column | Type | Description |

|--------|------|-------------|

| `month` | TEXT | Month label |

| `volume\_lakh` | DOUBLE PRECISION | UPI volume |

| `value\_crore` | DOUBLE PRECISION | UPI value |

| `PhonePe` | DOUBLE PRECISION | Monthly avg Google search interest |

| `Google Pay` | DOUBLE PRECISION | Monthly avg Google search interest |

| `Paytm` | DOUBLE PRECISION | Monthly avg Google search interest |

| `CRED` | DOUBLE PRECISION | Monthly avg Google search interest |



\---



\## 🔍 Key Findings



| # | Insight |

|---|---------|

| 1 | \*\*Peak months:\*\* April and November show highest MoM growth; March and December consistently dip |

| 2 | \*\*Ticket size decline:\*\* Average ticket size fell 14% from ₹1,516 → ₹1,305 — UPI is shifting to micro-payments |

| 3 | \*\*Strongest month:\*\* November averages 1,86,429 lakh transactions; March is weakest at 1,41,044 lakh |

| 4 | \*\*YoY growth:\*\* UPI volume grew \*\*33.4%\*\* from 2024 to 2025 — still firmly in expansion phase |

| 5 | \*\*Volume–value divergence:\*\* Volume grew \*\*80.6%\*\* vs value \*\*55.4%\*\* — a 25 percentage point gap |

| 6 | \*\*Milestone:\*\* 4.34 billion cumulative transactions across 26 months |

| 7 | \*\*Unbroken growth:\*\* The highest-volume month is always the most recent — growth has not stalled |

| 8 | \*\*Quarterly pattern:\*\* Q3 (Oct–Dec) peaks every year; Q4 (Jan–Mar) is weakest but fastest-growing at \*\*37.2% YoY\*\* |

| 9 | \*\*Paytm crisis:\*\* Paytm search interest collapsed \*\*83%\*\* after RBI restrictions, yet UPI volume grew \*\*80%\*\* — proving UPI is platform-agnostic |



\---



\## 📈 Charts



\### 1 — UPI Growth Trajectory

!\[UPI Growth](outputs/chart1\_upi\_growth.png)



\### 2 — Average Ticket Size Decline

!\[Ticket Size](outputs/chart2\_ticket\_size.png)



\### 3 — Seasonal Patterns by Month

!\[Seasonality](outputs/chart3\_seasonality.png)



\### 4 — Year-on-Year Comparison (2024 vs 2025)

!\[YoY Comparison](outputs/chart4\_yoy\_comparison.png)



\### 5 — Volume vs Value Divergence

!\[Divergence](outputs/chart5\_divergence.png)



\### 6 — Month-on-Month Growth Rate

!\[MoM Growth](outputs/chart6\_mom\_growth.png)



\### 7 — Quarterly Heatmap (India Financial Year)

!\[Quarterly Heatmap](outputs/chart7\_quarterly\_heatmap.png)



\### 8 — Cumulative Transactions

!\[Cumulative](outputs/chart8\_cumulative.png)



\### 9 — Paytm Crisis vs UPI Resilience (Google Trends)

!\[Google Trends](outputs/chart9\_google\_trends.png)



\---



\## 🛠️ Tools \& Technologies



| Category | Tool |

|----------|------|

| Language | Python 3.x |

| Notebook | JupyterLab |

| Database | PostgreSQL 15 + pgAdmin 4 |

| ORM / Connector | SQLAlchemy (`URL.create`) |

| Data | pandas, openpyxl |

| Visualisation | matplotlib, seaborn |

| Trends | pytrends |

| OS | Windows |



\---



\## ▶️ How to Run



\### 1. Clone the repository

```bash

git clone https://github.com/Anshumantiwari06/upi\_payments\_analysis.git

cd upi\_payments\_analysis

```



\### 2. Install dependencies

```bash

pip install pandas sqlalchemy psycopg2-binary matplotlib seaborn openpyxl pytrends

```



\### 3. Set up PostgreSQL

\- Create a database named `upi\_analysis`

\- Update your password in the connection block below



```python

from sqlalchemy import create\_engine

from sqlalchemy.engine import URL



connection\_url = URL.create(

&#x20;   drivername="postgresql",

&#x20;   username="postgres",

&#x20;   password="YOUR\_PASSWORD",   # ← replace this

&#x20;   host="localhost",

&#x20;   port=5432,

&#x20;   database="upi\_analysis"

)

engine = create\_engine(connection\_url)

```



\### 4. Run notebooks in order

```

01\_data\_collection.ipynb   ← loads RBI data into PostgreSQL

02\_sql\_analysis.ipynb      ← runs 8 analytical SQL queries

03\_visualizations.ipynb    ← generates all 9 charts

04\_google\_trends.ipynb     ← pulls Google Trends + correlation analysis

```



\---



\## ⚠️ Technical Notes



\- \*\*PostgreSQL connection:\*\* Always use `URL.create()` — plain connection strings break if the password contains special characters like `@`

\- \*\*ROUND() casting:\*\* Always cast to `::numeric` before `ROUND()` — columns are stored as `DOUBLE PRECISION`

\- \*\*Date functions:\*\* Cast `month` column to `::date` before using date functions — it is stored as `TEXT`

\- \*\*India financial year:\*\* Q1 = Apr–Jun, Q2 = Jul–Sep, Q3 = Oct–Dec, Q4 = Jan–Mar

\- \*\*pytrends rate limits:\*\* If you get a `429` error, wait 60 seconds and retry



\---



\## 👤 Author



\*\*Anshuman Tiwari\*\*  

Aspiring Data Analyst | Finance \& Fintech  

\[GitHub](https://github.com/Anshumantiwari06)



\---



\*Data sourced from Reserve Bank of India — Payment System Indicators (publicly available). Google Trends data via pytrends library.\*

