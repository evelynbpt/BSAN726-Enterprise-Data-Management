# Enterprise Data Management | BSAN 726

Evelyn Bui · University of Kansas · Fall 2026

[Read my reflection on Medium — How Many Restaurants Did Howard Order From?](https://medium.com/@evelyn.bpt/how-many-restaurants-did-howard-order-from-c0867206fa42)

## FAA wildlife strikes · Group 1

Our team used Oracle to explore when and where aircraft wildlife strikes were reported. We organized the source records into seven relational tables and built a star schema with six dimensions. Each row in FACT_STRIKE represents one report.

Our project guide records 17,352 reports in 2019, 11,627 in 2020 and 22,362 in 2024. The decline in 2020 raises a question about flight volume. To compare risk per flight, we would need flight counts for the same periods. Our extract ended on August 18, 2025, so the annual comparisons stop at 2024.

- [Oracle analysis](faa-project/analysis_oracle.sql) contains selected read-only queries adapted from our team guide. These require the populated Oracle 19c project tables. The queries check report counts, missing keys and known costs, then compare years, airports, months and seasons.
- [SQLite walkthrough](faa-project/demo_sqlite.sql) runs the same checks on four fictional reports. The example uses only the columns needed by the queries. Look for one missing airport key and a 50% drop from two reports to one. The partial 2025 record appears in the data checks and is excluded from the annual comparison.

[FAA Wildlife Strike Database](https://wildlife.faa.gov/) · Original data source

## Individual SQL practice

| Script | What to look for |
| --- | --- |
| [Restaurant orders](practice/restaurant_counts.sql) | One customer placed three orders at two restaurants. A second customer with the same name placed none. |
| [Warehouse checks](practice/warehouse_checks.sql) | Both tables show $200 in revenue, but one sale has a missing product key. |
| [Wildlife repair costs](practice/wildlife_strikes.sql) | Three reports show $6,000, $0 and an unknown cost. The two known values average $3,000. |

## Run the examples

Open the SQLite walkthrough or any practice file in a fresh SQLite session and execute the full script. Each contains its own fictional records. To see every result table from the command line, run the following from the repository root with SQLite installed.

```sh
sqlite3 -header -column :memory: < faa-project/demo_sqlite.sql
sqlite3 -header -column :memory: < practice/restaurant_counts.sql
sqlite3 -header -column :memory: < practice/warehouse_checks.sql
sqlite3 -header -column :memory: < practice/wildlife_strikes.sql
```

The Oracle analysis draws on shared group work. The SQLite examples are AI-assisted adaptations for practice. This repository omits the original data, assignment prompts and team setup scripts.
