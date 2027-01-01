# 10 beginner SQL lessons with PostgreSQL

ShopMart recorded $1,645 in gross revenue from completed January orders. A query that joins each order to its line items reports $3,475. Both queries run successfully. Which rows account for the extra $1,830?

In these ten lessons, you’ll investigate that discrepancy and build three reports for ShopMart, a fictional e-commerce business. The examples use a small synthetic dataset so you can trace a result back to individual orders.

## Get started

Use an empty PostgreSQL database or a dedicated empty schema. The examples were tested with PostgreSQL 16.2.

1. Run [01_schema.sql](setup/01_schema.sql) once to create the three tables.
2. Run [02_sample_data.sql](setup/02_sample_data.sql) once in the same database and schema.
3. Run this check. You should see **8 customers, 20 orders and 31 line items** across all dates.

```sql
SELECT
    (SELECT COUNT(*) FROM customers) AS customers,
    (SELECT COUNT(*) FROM orders) AS orders,
    (SELECT COUNT(*) FROM order_items) AS order_items;
```

Run one statement at a time within each lesson. Some examples deliberately produce misleading results. Compare them with the corrected versions before using the numbers. Each final report runs independently after setup.

## 1. Measure customer activity

How many orders did each customer place in January 2025? Include customers who placed none.

| Lesson | What to investigate |
| --- | --- |
| [01 · Column aliases](lessons/01_alias_scope.sql) | Why can’t a `WHERE` clause reference a new `SELECT` alias? |
| [02 · Logical query processing](lessons/02_logical_order.sql) | Why does moving the date filter from `ON` to `WHERE` remove customer 105? |
| [03 · WHERE and HAVING](lessons/03_where_and_having.sql) | Which customers placed at least one order and completed every order they placed? |
| [04 · NULL and three-valued logic](lessons/04_null_logic.sql) | How do you distinguish an unknown discount from a recorded zero? |
| [05 · Counting rows and values](lessons/05_counting.sql) | Why do three counts over the same join return 18, 17 and 3? |

**[Run the customer activity report](reports/01_customer_activity.sql)** — Expect eight customers, including customer 105 with zero orders. Across all customers, 17 orders were placed, 11 were completed and seven had a positive discount.

## 2. Analyze completed orders

How can you show each completed order alongside customer totals without counting revenue twice?

| Lesson | What to investigate |
| --- | --- |
| [06 · Row multiplication in joins](lessons/06_join_multiplication.sql) | Why does order 1004 contribute $600 to the inflated total when its gross value is $200? |
| [07 · Window functions](lessons/07_window_functions.sql) | How can you calculate customer totals while retaining one row per order? |

**[Run the completed orders report](reports/02_completed_orders.sql)** — Expect 11 orders containing 29 units. Customer 102 bought seven units across three orders. Two have known net revenue totaling $380. Customer totals repeat on each order row, so sum only the order-level amounts.

## 3. Report monthly performance

What share of January orders were completed, and how much net revenue can you calculate from the recorded discounts?

| Lesson | What to investigate |
| --- | --- |
| [08 · Conditional aggregation](lessons/08_conditional_aggregation.sql) | How do you count completed orders while keeping all orders in the denominator? |
| [09 · Integer division](lessons/09_integer_division.sql) | Why does casting after division still yield 0%? |
| [10 · Timestamp filtering](lessons/10_timestamp_filtering.sql) | Why does a date-only upper bound miss order 1004 at 23:59:30 on January 31? |

**[Run the monthly summary](reports/03_monthly_summary.sql)** — Of 17 January orders, 11 were completed, three were cancelled and three remained pending. Five customers completed purchases. The completion rate was **64.71%**.

Nine completed orders contributed **$1,350 in known net revenue**. The other two have missing discounts, so their net revenue is unknown. The January filter excludes order 1019, placed exactly at midnight on February 1.

## How the tables fit together

```mermaid
erDiagram
    customers ||--o{ orders : places
    orders ||--o{ order_items : contains
    customers {
        integer customer_id PK
        date signup_date
        varchar channel
    }
    orders {
        integer order_id PK
        integer customer_id FK
        timestamp order_at
        varchar status
        numeric gross_value
        numeric discount_amount
    }
    order_items {
        integer item_id PK
        integer order_id FK
        integer product_id
        integer quantity
    }
```

One order can have several line items, and each line item can represent multiple units. For example, order 1004 has three line items with quantities of 1, 1 and 3. Sum those quantities by order before joining them to the order amounts.

## Optional error demonstrations

Run these separately, outside a transaction. PostgreSQL should reject both statements.

- [Lesson 1 — Unavailable alias](errors/01_alias.sql) raises `42703` because the alias is unavailable in `WHERE`.
- [Lesson 3 — Aggregate in WHERE](errors/03_aggregate.sql) raises `42803` because `WHERE` filters rows before grouping.

The examples focus on query correctness. The dataset is too small to draw conclusions about production performance.

## License

The SQL scripts, database schema, and synthetic ShopMart dataset
in this repository are distributed under the [MIT License](LICENSE).

The accompanying article and its illustrations are excluded from
this license. All rights to those materials are reserved by their
respective copyright holders.

[Gabe Brodeur](https://github.com/brodg0215)
