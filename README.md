# SQL Assignment – PostgreSQL

## Overview

This repository contains solutions to 10 SQL problems implemented using **PostgreSQL 19**.

The solutions cover fundamental and intermediate SQL concepts, including:

- Joins and self-joins
- Aggregate functions and grouping
- Subqueries
- Common Table Expressions (CTEs)
- Window-related problem solving
- CASE expressions
- Date and string functions
- Set operations

## Project Structure

```text
sql-assignment/
│
├── solutions/
│   ├── 01_managers.sql
│   ├── 02_nth_highest_salary.sql
│   ├── 03_most_friends.sql
│   ├── 04_swap_seats.sql
│   ├── 05_customers_all_products.sql
│   ├── 06_orders_in_2019.sql
│   ├── 07_first_login_date.sql
│   ├── 08_product_prices.sql
│   ├── 09_transactions_chargebacks.sql
│   └── 10_team_points.sql
│
├── results/
│   └── screenshots/
│       ├── Q1.png
│       ├── Q2.png
│       ├── Q3.png
│       ├── Q4.png
│       ├── Q5.png
│       ├── Q6.png
│       ├── Q7.png
│       ├── Q8.png
│       ├── Q9.png
│       └── Q10.png
│
└── README.md
```

## Prerequisites

- PostgreSQL 19 or compatible PostgreSQL version
- PostgreSQL command-line tool (`psql`)
- Git

## How to Run

1. Clone the repository:

   ```bash
   git clone https://github.com/Kaushal1122/sql-assignment.git
   ```

2. Navigate to the project directory:

   ```bash
   cd sql-assignment
   ```

3. Create a PostgreSQL database:

   ```sql
   CREATE DATABASE sql_assignment;
   ```

4. Execute an individual SQL solution:

   ```bash
   psql -U postgres -d sql_assignment -f solutions/01_managers.sql
   ```

   Replace `01_managers.sql` with the required SQL filename to execute another solution.

## Results

Execution screenshots for all 10 SQL solutions are available in the `results/screenshots/` directory.