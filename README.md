# Amazon Reviews Data Engineering Pipeline (Capstone Project)

## Project Overview

This project implements a **fully automated end-to-end cloud data engineering pipeline** that ingests, processes, and analyzes Amazon product review data using AWS services and Snowflake.

The pipeline downloads the Amazon review dataset, processes the raw JSON data using AWS Glue, stores optimized Parquet files in Amazon S3, and allows querying the processed data directly from Snowflake.

Infrastructure provisioning is fully automated using **Terraform and GitHub Actions**.

---

# Architecture

The pipeline integrates several cloud technologies:

**Infrastructure**

* Terraform
* GitHub Actions

**AWS Services**

* AWS Step Functions
* AWS Glue
* Amazon S3
* AWS IAM
* AWS Lambda

**Data Warehouse**

* Snowflake

**Data Format**

* JSON
* Parquet

---

# Pipeline Architecture

```
GitHub Repository
       │
       ▼
GitHub Actions (CI/CD)
       │
       ▼
Terraform Infrastructure Deployment
       │
       ▼
AWS Step Functions (Pipeline Orchestration)
       │
       ▼
Glue Job – Download Amazon Dataset
       │
       ▼
Amazon S3 (Raw Data)
       │
       ▼
Glue Job – Flatten JSON Dataset
       │
       ▼
Amazon S3 (Flattened Parquet Files)
       │
       ▼
Snowflake Storage Integration
       │
       ▼
Snowflake External Stage
       │
       ▼
Snowflake SQL Analytics
```

---

# Data Pipeline Workflow

### Step 1 — Infrastructure Deployment

Infrastructure is provisioned automatically using **Terraform** via **GitHub Actions**.

Resources created include:

* S3 bucket
* IAM roles
* Glue jobs
* Step Functions workflow
* Lambda functions
* Snowflake database objects

---

### Step 2 — Data Ingestion

An AWS Glue job downloads the **Amazon Product Reviews dataset** and stores the raw JSON files in Amazon S3.

Dataset Source:
https://nijianmo.github.io/amazon

---

### Step 3 — Data Transformation

A second Glue job processes the raw JSON data by:

* Parsing nested structures
* Flattening complex JSON fields
* Converting data into **Parquet format**

The processed files are stored in:

```
S3 Bucket
├── flattened/
│   ├── meta/
│   └── reviews/
```

---

### Step 4 — Pipeline Orchestration

AWS Step Functions orchestrates the execution of the pipeline:

```
Start
  ↓
Glue Download Job
  ↓
Glue Flatten Job
  ↓
Lambda Success Notification
  ↓
End
```

---

### Step 5 — Snowflake Integration

Snowflake accesses the data stored in S3 through:

* Storage Integration
* External Stage
* Parquet File Format

Example query:

```sql
SELECT
  $1:asin::string AS asin,
  $1:overall::float AS rating,
  $1:reviewText::string AS review_text,
  $1:reviewTime::string AS review_time,
  $1:reviewerID::string AS reviewer_id,
  $1:reviewerName::string AS reviewer_name,
  $1:summary::string AS summary,
  $1:unixReviewTime::number AS unix_review_time
FROM @capstone_stage/reviews
(
  FILE_FORMAT => parquet_ff,
  PATTERN => '.*\\.parquet'
)
LIMIT 10;
```

---

# Project Structure

```
project/
│
├── .github/workflows
│
├── infra
│   ├── terraform files
│
├── transform
│   ├── Glue ETL scripts
│
├── assets
│   └── architecture diagrams
│
└── README.md
```

---

# Results

The pipeline successfully:

* Downloads the Amazon review dataset
* Processes and flattens nested JSON files
* Stores optimized Parquet data in Amazon S3
* Queries the dataset directly from Snowflake

Example extracted data fields:

* Product ASIN
* Rating
* Review text
* Reviewer information
* Review timestamp

---

# Technologies Used

AWS
Terraform
GitHub Actions
AWS Step Functions
AWS Glue
Amazon S3
Snowflake
Python
Parquet

---

# Author

Amin Shahin
Data Engineering Capstone Project


## Pipeline Execution Evidence

### GitHub Actions Deployment
![GitHub Actions Success](./screenshots/01-github-actions-success.png)

### Step Functions Pipeline Execution
![Step Functions Success](./screenshots/02-step-functions-success.png)

### S3 Scripts Folder
![S3 Scripts](./screenshots/03-s3-scripts.png)

### S3 Flattened Meta Data
![S3 Meta](./screenshots/04-s3-flattened-meta.png)

### S3 Flattened Reviews Data
![S3 Reviews](./screenshots/05-s3-flattened-reviews.png)

### Snowflake Stage File Listing
![Snowflake Stage](./screenshots/06-snowflake-stage-list.png)

### Snowflake Query Results
![Snowflake Query](./screenshots/07-snowflake-final-query.png)
