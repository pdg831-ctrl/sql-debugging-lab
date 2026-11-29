
# SQL Debugging Lab

A practical collection of SQL debugging case studies using PostgreSQL.

This project demonstrates how common SQL mistakes can affect business reporting, how to identify their root causes, and how to implement and validate reliable solutions.

## Case Studies

| Case | Problem | Status |
|---|---|---|
| 01 | Inflated revenue due to incorrect joins | Completed |
| 02 | NULL handling and incorrect aggregations | Planned |
| 03 | Duplicate records and deduplication | Planned |
| 04 | Incorrect ranking using window functions | Planned |
| 05 | Incorrect CASE logic | Planned |

## Case 01: Join Fan-out

**Business problem:** A revenue report was overstating sales because multiple payment records were joined directly to individual order-item records.

**Root cause:** A one-to-many relationship between orders and payments caused order-item rows to be duplicated during the join.

**Incorrect revenue:** 39,071

**Correct revenue:** 34,574

**Solution:** Used EXISTS to check for completed payments without multiplying order-item rows.

## Tools Used

- PostgreSQL 18
- SQL
- pgAdmin 4
- GitHub

## Project Structure

- `01_join_fanout/`: Problem query, diagnostic query, corrected solution and case documentation.

## Purpose

This repository demonstrates practical SQL problem-solving skills through reproducible examples based on synthetic e-commerce data.

