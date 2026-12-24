# 🏦 Berka Banking Dataset Analysis | SQL & Power BI

This repository presents **two standalone analyses** of the **Berka Czech Bank dataset**—one built using **SQL** and the other built using **Power BI** (branded as **Golmaal Bank – Enterprise Banking Analytics**)—along with the raw dataset files and a project report. Both analyses were developed separately on the same dataset, with selected key outputs spot-checked across both tools to confirm consistency.

---

## 📌 Project Overview

The Berka dataset captures core banking operations across accounts, clients, districts, dispositions, loans, standing orders, credit cards, and transactions. This repository organizes the work into two independent analytical tracks:

- **SQL Analysis (`sql_queries/`):** 6 standalone SQL scripts covering exploratory analysis, relational joins, aggregations, and key banking metrics.
- **Power BI Dashboard (`powerbi_and_report/`):** A 5-page interactive report built independently with Power Query, data modeling, DAX measures, and visual dashboards.
- **Project Report (`powerbi_and_report/`):** Written summary documenting the approach, observations, and key findings.

---

## 🔄 Project Approach

```mermaid
flowchart TB
    A[Berka Raw Dataset<br/>8 CSV Files] --> B[SQL Analysis<br/>6 Standalone Queries]
    A --> C[Power BI Analysis<br/>5-Page Dashboard & DAX]
    B --> D[Spot-Check Key Outputs]
    C --> D
    D --> E[Project Report & Insights]
```

---

## 🗂️ Dataset Overview (`dataset/`)

| File | Description |
| :--- | :--- |
| `account.csv` | Static characteristics of each bank account |
| `client.csv` | Demographic information about clients |
| `disp.csv` | Links clients to accounts (`OWNER` / `DISPONENT`) |
| `district.csv` | Demographic and economic statistics by region |
| `loan.csv` | Loans granted to accounts and their status |
| `order.csv` | Permanent payment orders and debits |
| `card.csv` | Credit cards issued to accounts |
| `trans.csv` | Historical account transactions |

---

## 📊 Dashboard Preview

The Power BI report covers five dedicated analytical pages:

| Executive Banking Overview | Customer & Regional Analytics |
| :---: | :---: |
| ![Executive Banking Overview](images/Screenshot%202026-11-22%20220235%20-%20Copy.png) | ![Customer & Regional Analytics](images/Screenshot%202026-11-22%20220238%20-%20Copy.png) |

| Transaction Analytics | Loan Portfolio & Credit Risk |
| :---: | :---: |
| ![Transaction Analytics](images/Screenshot%202026-11-22%20220249%20-%20Copy.png) | ![Loan Portfolio & Credit Risk](images/Screenshot%202026-11-22%20220254%20-%20Copy.png) |

| Banking Products & Card Intelligence |
| :---: |
| ![Banking Products & Card Intelligence](images/Screenshot%202026-11-22%20220300%20-%20Copy.png) |

---

## 🧰 Tools & Technologies

- **SQL** – Standalone querying, joins, aggregations, and metric calculation
- **Power BI Desktop** – Power Query, relational data modeling, DAX measures, and interactive dashboards
- **Git & GitHub** – Version control and project documentation

---

## 💡 Key Insights

### 1. Executive Snapshot (Filtered View: 1996)
- Across **5K total accounts**, the bank recorded **197K transactions** totaling **1.16bn** in transaction volume with a **net cash flow of 85.77M** and **116 cards** issued in 1996.
- Transaction volume by payment purpose is dominated by **Other** payments, followed by **Household Payment**, **Pension Credit**, and **Loan Payment**.

### 2. Customer & Regional Distribution
- The customer base spans **77 districts** (~**70 customers per district** on average) with an **average urban ratio of 63.04**.
- **South Moravia** and **North Moravia** lead in total customers, while **Prague** stands out as a major high-volume, 100% urban outlier with over 600 customers.
- Account dispositions are split between **OWNER (83.81%)** and **DISPONENT (16.19%)**.

### 3. Transaction Patterns (All Years: 1993–1998)
- Total historical activity reaches **1M transactions**, comprising **3.23bn in deposits** and **2.82bn in withdrawals** (**avg. transaction amount: 5.92K**).
- **Cash Deposits** and **Cash Withdrawals** account for the largest share of transaction value, followed by **Transfer In** and **Transfer Out**.
- Transaction volume is **evenly spread across all seven weekdays** (~150K per day).
- Net cash flow shows recurring **sharp seasonal dips at the start of each year (1994–1998)** before rebounding.
- The most active accounts include **Account ID 2762** (634 transactions, 73,99,357.60), **2838** (567 transactions, 73,65,804.70), and **9833** (547 transactions, 70,37,938.10).

### 4. Loan Portfolio & Credit Risk
- The bank holds **682 total loans** worth **103.26M**, with **448 outstanding loans** and an overall **default rate of 11.14%**.
- Breakdown by repayment status:
  - **Running – No Problems:** 403 loans (59.09%)
  - **Completed – No Problems:** 203 loans (29.77%)
  - **Running – Payment Problems:** 45 loans (6.60%)
  - **Completed – Payment Problems:** 31 loans (4.55%)
- **Hl.m. Praha** and **Brno - mesto** record the highest counts of loans with payment problems, and **60-month loans** carry the highest average loan amounts across categories.

### 5. Banking Products & Card Intelligence
- **892 total cards** are issued across three tiers: **Classic: 659 (73.88%)**, **Junior: 145 (16.26%)**, and **Gold: 88 (9.87%)**.
- Card issuance grew steadily from **1993 through 1998**, led regionally by **North Moravia**, **Prague**, and **South Moravia**.
- **Monthly** statement issuance is overwhelmingly preferred over Weekly and After Transaction frequencies.

### 6. Cross-Tool Check
- Selected headline metrics from the Power BI dashboard (account counts, loan status breakdown, transaction totals, and card counts) were spot-checked against the standalone SQL query outputs to confirm the results.

---

## ▶️ How to Explore This Project

1. **SQL Scripts:** Browse the 6 `.sql` files in `sql_queries/` to review the standalone queries and analysis logic.
2. **Power BI Dashboard:** Download and **extract the `.zip` file** inside `powerbi_and_report/`, then open the `.pbix` file in **Power BI Desktop** to interact with the visuals and slicers.
3. **Project Report:** Open the report file inside `powerbi_and_report/` for the full summary and takeaways.

---

## ✍️ Author

**Omkar Rajesh Shirsat**  
M.Sc. Big Data Analytics | St. Xavier's College, Mumbai
