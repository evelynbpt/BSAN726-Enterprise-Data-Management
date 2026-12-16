# FAA wildlife strikes | Group 1

Our team studied changes in reported strikes across time and airports. The project used Oracle 19c and prepared CSV exports for Tableau. This folder reconstructs the workflow from our SQL guide, including the team’s relational DDL, loading code and corrections. The extra comparison in script 18 excludes the partial year.

## Running the project

For a quick trial, run [the standalone SQLite example](demo_sqlite.sql) in a new SQLite session. It uses four fictional reports. The Oracle workflow below requires the project extract and matching source columns.

1. Use a fresh Oracle schema. Import the [FAA extract](https://wildlife.faa.gov/) as UTF-8 CSV into FAA2025_2. Verify the imported headers and types against scripts 05–07. The original input used SIZE, a timestamp for TIME, and a date for INCIDENT_DATE.
2. Run script 01 in sections. Verify the table names before enabling the commented rename. Confirm the source IDs are present and unique. If FAA2025_RAW already exists, skip the rename and check the existing table.
3. Run 02–07 once to create and populate seven relational tables. Review the parent attribute choices where several labels occur for one ID. MAX selects a value without resolving disagreements.
4. Run 08–11 to build six dimensions and the fact table. Stop if an incident links to multiple airports. Resolve the duplicates before loading facts with 12. Several scripts commit changes. If the warehouse is populated, start at 13.
5. Reconcile counts, known costs and downtime with 13. Use 14–18 for reporting. Export the airport and monthly result grids from 15 and 16 separately as CSV.

## Script index

| Step | Oracle SQL |
| --- | --- |
| 01 | [Import and inspect the source](oracle/01_import_checks.sql) |
| 02 | [Relational database: parent tables](oracle/02_parent_tables.sql) |
| 03 | [Relational database: incident table](oracle/03_strike_report.sql) |
| 04 | [Relational database: relationships](oracle/04_relationships.sql) |
| 05 | [Load the parent tables](oracle/05_load_parents.sql) |
| 06 | [Load incident records](oracle/06_load_incidents.sql) |
| 07 | [Load relationships and verify](oracle/07_load_relationships.sql) |
| 08 | [Data warehouse: date dimension](oracle/08_date_dimension.sql) |
| 09 | [Airport and species dimensions](oracle/09_airport_species_dimensions.sql) |
| 10 | [Remaining dimensions](oracle/10_remaining_dimensions.sql) |
| 11 | [Fact table structure](oracle/11_fact_table.sql) |
| 12 | [ETL: populate the fact table](oracle/12_load_fact.sql) |
| 13 | [Warehouse validation](oracle/13_validation.sql) |
| 14 | [Proof of concept: COVID-19](oracle/14_annual_trends.sql) |
| 15 | [Proof of concept: geography](oracle/15_airport_map.sql) |
| 16 | [Tableau export and optional queries](oracle/16_tableau_monthly.sql) |
| 17 | [Optional analysis and design comparison](oracle/17_optional_analysis.sql) |
| 18 | [Year-over-year change for 2016–2024](oracle/18_full_years.sql) |

## How to read the results

The team guide records 155,457 successful imports out of 155,465 rows. Eight rejected records remain unresolved. Only imported rows enter the reconciliation. Each FACT_STRIKE row represents one INDEX_NR and links to the date, airport, species, operator, aircraft and flight phase dimensions. Unknown costs remain null. Compare the number of known costs alongside totals.

The last date in the project extract was August 18, 2025. Script 14 preserves that partial year for inspection. Script 18 compares adjacent full years. The monthly export should contain 108 months for the project extract. The map uses airport coordinates, which can differ from strike locations.

## Design alternative

The project used a star schema. The guide also illustrated a snowflake design. The following hypothetical tables were never created or benchmarked. This example stays outside the executable scripts.

```sql
SELECT S.STATE,R.FAA_REGION,SUM(F.STRIKE_COUNT) AS TOTAL_STRIKES
FROM FACT_STRIKE F JOIN DIM_AIRPORT_SF A ON F.AIRPORT_KEY=A.AIRPORT_KEY
LEFT JOIN DIM_STATE S ON A.STATE_KEY=S.STATE_KEY
LEFT JOIN DIM_REGION R ON A.REGION_KEY=R.REGION_KEY
GROUP BY S.STATE,R.FAA_REGION;
```
