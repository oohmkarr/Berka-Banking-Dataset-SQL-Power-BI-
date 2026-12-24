# 🏦 Berka Banking Dataset Analysis | SQL & Power BI

This repository contains **two standalone analyses** of the **Berka Czech Bank dataset**—one built using **SQL** and the other built using **Power BI**—along with the raw dataset files and a project report. Both analyses were created separately on the same dataset, with selected headline outputs spot-checked across both tools to verify consistency.

---

## 📌 Project Overview

The Berka dataset covers core banking operations across accounts, clients, districts, dispositions, loans, standing orders, cards, and transactions. This project explores the dataset from two angles:

- **SQL Analysis (`sql_queries/`):** 6 standalone SQL scripts covering table exploration, aggregations, joins, and key banking metrics.
- **Power BI Dashboard (`powerbi_and_report/`):** An interactive report built with Power Query, relational data modeling, DAX measures, and visual dashboards.
- **Project Report (`powerbi_and_report/`):** Documentation summarizing the methodology, observations, and key takeaways.

---

## 🔄 Project Approach

```mermaid
flowchart TB
    A[Berka Raw Dataset<br/>8 CSV Files] --> B[SQL Analysis<br/>6 Standalone Queries]
    A --> C[Power BI Analysis<br/>Data Model, DAX & Dashboard]
    B --> D[Spot-Check Key Outputs]
    C --> D
    D --> E[Project Report & Insights]
