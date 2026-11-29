# Case 01: Revenue Overstated Due to JOIN Fan-Out

## Business Scenario

An analyst is calculating revenue from delivered orders.
The query joins orders, order items, and payments.

However, the reported revenue is higher than expected.

## Problem

The original query returns ₹39,071, while the correct
revenue is ₹34,574.

## Root Cause

The `orders` table has a one-to-many relationship with
both `order_items` and `payments`.

When an order has multiple item records and multiple
payment records, joining both child tables directly
creates duplicate combinations.

For example, order 1002 has:
- 2 order-item records
- 2 completed payment records

The join produces 4 rows instead of 2, causing each
item's revenue to be counted twice.

## Incorrect Approach

Joining raw order-item and payment records directly
and then summing item revenue causes fan-out.

See `problem.sql`.

## Diagnosis

The diagnostic queries in `diagnosis.sql` help:
- Inspect the duplicated rows for order 1002
- Identify orders with multiple payment records
- Understand how the join affects the revenue calculation

## Solution

Two approaches are demonstrated in `solution.sql`:

1. **EXISTS:** Use this when the requirement is only to
   check whether an order has at least one completed payment.
2. **Aggregate before joining:** Summarise each child table
   to one row per order before joining the results.

Both approaches avoid the row multiplication that caused
the original issue.

## Results

| Metric | Revenue |
|---|---:|
| Incorrect query | ₹39,071 |
| Correct query | ₹34,574 |
| Overstatement | ₹4,497 |

## Key Learning

When joining multiple one-to-many tables, understand the
resulting row grain before performing aggregations.

`SUM(DISTINCT ...)` is not a general solution because
different legitimate records can have identical values.

## How to Run

1. Run the database setup script to create and populate
   the sample tables.
2. Run `problem.sql` to reproduce the issue.
3. Run `diagnosis.sql` to inspect the join behaviour.
4. Run `solution.sql` to compare the corrected approaches.

## Tools

- PostgreSQL
- SQL
- pgAdmin 4
  
