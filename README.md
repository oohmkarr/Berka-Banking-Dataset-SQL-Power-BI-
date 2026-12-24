# 🏦 Berka Banking Dataset Analysis | SQL & Power BI

This repository presents **two standalone analyses** of the **Berka Czech Bank dataset**—one built using **SQL** and the other built using **Power BI**—along with the raw dataset files and a project report. Both analyses were developed separately on the same dataset, with selected key outputs spot-checked across both tools to confirm consistency.

---

## 📌 Project Overview

The Berka dataset captures core banking operations across accounts, clients, districts, dispositions, loans, standing orders, credit cards, and transactions. This repository organizes the work into two independent analytical tracks:

- **SQL Analysis (`sql_queries/`):** 6 standalone SQL scripts covering exploratory analysis, relational joins, aggregations, and key banking metrics.
- **Power BI Dashboard (`powerbi_and_report/`):** An interactive report built independently with Power Query, data modeling, DAX measures, and visual dashboards.
- **Project Report (`powerbi_and_report/`):** Written summary documenting the approach, observations, and key findings.

---

## 🔄 Project Approach

```mermaid
flowchart TB
    A[Berka Raw Dataset<br/>8 CSV Files] --> B[SQL Analysis<br/>6 Standalone Queries]
    A --> C[Power BI Analysis<br/>Data Model, DAX & Dashboard]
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
| `disp.csv` | Links clients to accounts (owner/disponent) |
| `district.csv` | Demographic and economic statistics by region |
| `loan.csv` | Loans granted to accounts and their status |
| `order.csv` | Permanent payment orders and debits |
| `card.csv` | Credit cards issued to accounts |
| `trans.csv` | Historical account transactions |

---

## 📊 Dashboard Preview

> *Replace the filenames below with your actual screenshot names in `images/`.*

| Overview Page | Loan & Transaction Analysis |
| :---: | :---: |
| ![Dashboard Page 1](images/dashboard_page1.png) | ![Dashboard Page 2](images/dashboard_page2.png) |

---

## 🧰 Tools & Technologies

- **SQL** – Standalone querying, joins, aggregations, and metric calculation
- **Power BI Desktop** – Power Query, data modeling, DAX measures, and interactive dashboards
- **Git & GitHub** – Version control and project documentation

---

## 💡 Key Insights

- **Customer & Account Distribution:** *(Add your top finding here)*
- **Loan Portfolio Performance:** *(Add your exact breakdown of loan statuses)*
- **Transaction Trends:** *(Add your main takeaway on transaction volume and value)*
- **Cross-Tool Check:** Selected headline metrics from the Power BI dashboard were checked against the SQL query outputs to confirm the findings.

---

## ▶️ How to Explore This Project

1. **SQL Scripts:** Browse the 6 `.sql` files in `sql_queries/` to review the queries and analysis logic.
2. **Power BI Dashboard:** Download and **extract the `.zip` file** inside `powerbi_and_report/`, then open the `.pbix` file in **Power BI Desktop** to interact with the visuals and slicers.
3. **Project Report:** Open the report file inside `powerbi_and_report/` for the full summary and takeaways.

---

## ✍️ Author

**Omkar Rajesh Shirsat**  
M.Sc. Big Data Analytics | St. Xavier's College, Mumbai
