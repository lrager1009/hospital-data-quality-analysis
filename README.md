# Hospital Data Quality & Analysis

## Project Overview

This project uses SQL to examine, validate, clean, and analyze publicly available hospital data from the Centers for Medicare & Medicaid Services (CMS), with a focus on Indiana hospital facilities.

The project combines my professional background in healthcare operations, revenue cycle, and electronic health records with hands-on training in SQL and data analytics.

## Tools Used

- PostgreSQL
- pgAdmin 4
- SQL
- GitHub

## Data Source

[CMS Hospital General Information Dataset](https://data.cms.gov/provider-data/dataset/xubh-q36u)
[Download the original project dataset (CSV)](data/Hospital_General_Information_2.csv)
Dataset downloaded: December 30, 2026

- 5,435 hospital facility records
- 38 original columns
- Publicly available facility-level data
- No confidential patient information

## Project Workflow

1. Created a dedicated PostgreSQL database.
2. Designed a raw staging table and imported the CSV.
3. Performed seven data quality validation checks.
4. Standardized unavailable ratings and converted rating data types.
5. Created a cleaned analytical table containing 14 selected columns.
6. Verified record counts and facility IDs after transformation.
7. Conducted exploratory data analysis focused on Indiana.

## Data Quality Findings

| Validation | Result |
|---|---:|
| Imported records | 5,435 |
| Unique facility IDs | 5,435 |
| Duplicate facility IDs | 0 |
| Invalid facility ID lengths | 0 |
| Missing facility names | 0 |
| Invalid hospital ratings | 0 |
| Unavailable hospital ratings | 2,269 |
| Records lost during cleaning | 0 |

Unavailable ratings were converted from text to SQL NULL values while preserving all original facility records.

## Indiana Hospital Analysis

| Metric | Result |
|---|---:|
| Total hospital facilities | 145 |
| Facilities with emergency services | 115 |
| Facilities without emergency services | 30 |
| Facilities with available ratings | 89 |
| Facilities without available ratings | 56 |
| Average available Indiana rating | 3.35 |
| Average available rating across the dataset | 3.21 |

### Indiana Hospitals by Type

| Hospital Type | Count |
|---|---:|
| Acute Care Hospitals | 79 |
| Critical Access Hospitals | 33 |
| Psychiatric | 31 |
| Acute Care - Veterans Administration | 2 |

### Key Findings

- 79.31% of Indiana facilities provide emergency services.
- Acute care hospitals represent the largest hospital category in Indiana.
- 61.38% of Indiana facilities have an available overall hospital rating.
- The unweighted average rating among rated Indiana facilities is 3.35, compared with 3.21 across all rated facilities in the dataset.

Unavailable ratings do not necessarily indicate poor performance. The calculated averages exclude unavailable ratings and should not be interpreted as official CMS aggregate performance scores.

## SQL Skills Practiced

- Database and table creation
- CSV data ingestion
- Data quality validation
- Filtering and sorting
- Aggregate functions
- GROUP BY and DISTINCT
- LEFT JOIN and missing-record identification
- NULL handling
- Data type conversion
- Data transformation
- Exploratory data analysis

## SQL Scripts

1. [Table creation](sql/01_create_tables.sql)
2. [Data validation](sql/02_data_validation.sql)
3. [Data cleaning](sql/03_data_cleaning.sql)
4. [Hospital analysis](sql/04_hospital_analysis.sql)

## Reproducing the Project

1. Create a new PostgreSQL database named hospital_analytics.
2. Execute 01_create_tables.sql.
3. Import the CMS CSV into hospitals_raw using pgAdmin.
4. Select CSV format, UTF8 encoding, comma delimiter, and enable Header.
5. Execute the remaining SQL scripts in numerical order.

Use a fresh database when reproducing the project to avoid duplicate imports or existing-table errors.

## Learning Experience

This guided portfolio project was completed as part of my ongoing SQL and data analytics training. I practiced writing, executing, validating, and troubleshooting SQL queries in PostgreSQL while applying healthcare-related business questions to real public data.
