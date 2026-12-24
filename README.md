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
