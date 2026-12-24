# 🏦 Berka Banking Analytics | SQL & Power BI

An end-to-end banking analytics project analyzing the **Berka Czech Bank dataset** using **SQL** for relational data querying and **Power BI** for interactive dashboarding, KPI tracking, and loan/customer insights.

---

## 📌 Project Overview

Financial institutions rely on clean transactional, demographic, and credit data to monitor portfolio health, reduce loan defaults, and understand customer behavior. This project transforms the relational Berka banking tables into actionable business insights.

### Key Business Questions Answered
- How are accounts, clients, and districts distributed across regions?
- What is the overall loan portfolio performance (repaid vs. defaulted/running loans)?
- Which transaction types and spending patterns drive the highest volume and value?
- How do credit card issuance and account tenure correlate with loan status and balances?

---

## 🔄 Workflow

```mermaid
flowchart LR
    A[Berka Raw Data<br/>Accounts, Clients, Loans, Transactions] --> B[SQL<br/>Data Cleaning, Joins & Aggregations]
    B --> C[Power BI<br/>Data Modeling & DAX Measures]
    C --> D[Interactive Dashboards<br/>KPIs & Visual Storytelling]
