# Data Ingestion Pipeline - DataFlow Logistics

## 📝 Project Overview

This project simulates a real-world scenario for **DataFlow Logistics**, a fictitious company facing freight pricing challenges due to currency volatility and a lack of integration between its core operational systems (PostgreSQL) and external market data. 

The objective was to design and build a robust, automated pipeline using **n8n** to ingest daily exchange rate data, process business rules, and automatically alert stakeholders about critical currency variations that impact the company's profit margins.


## 🚀 Solution Architecture

The pipeline operates on two main strategies:
1. **Manual Backfill:** Extraction of the last 30 days of historical exchange rates for initial baseline analysis.
2. **Automated Schedule (6h):** Continuous ingestion of exchange rates (`USD -> BRL/EUR`) to keep the data warehouse updated.

**Data Flow:**
`Frankfurter API` ➡️ `n8n (Orchestrator)` ➡️ `PostgreSQL (Raw Layer -> Gold Layer)` ➡️ `Slack (Alerts)`

![Pipeline Architecture](docs/pipeline-architecture.jpg)

## 🛠 Technologies Used

* **Orchestration:** n8n (Workflows, Webhooks).
* **Database:** PostgreSQL (Data Modeling, SQL, UPSERTs).
* **Integration:** REST API (Frankfurter.dev).
* **Communication:** Slack API (Business alerts).

## 💡 Technical Highlights

* **Idempotency:** Implementation of `ON CONFLICT DO NOTHING/UPDATE` in SQL queries to ensure the pipeline can be executed multiple times without data duplication.
* **Data Transformation:** Utilization of `Code Nodes` (JavaScript) within n8n to parse the API payload and prepare it for structured database insertion.
* **Data Engineering (Gold Layer):** Creation of a consolidated `fretes_convertidos` table, where the base freight value in USD is joined with the most recent exchange rate to calculate the local currency value accurately.
* **Monitoring and Alerts:** Embedded conditional logic that detects currency variations exceeding 2% over a 7-day rolling window, triggering automated Slack notifications for the business team.

## 📂 How to Run the Project

1. **Clone the repository** and set up your PostgreSQL database using the provided `schema.sql` script.
2. **Import the workflow** available in `workflows/dataflow_pipeline.json` into n8n environment.
3. **Configure the credentials** for your database and Slack Webhook in the corresponding n8n nodes.
4. **Activate the workflow** and monitor the executions.