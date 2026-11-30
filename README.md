# Relational Database Design

A small MySQL database for a retail order system. Customer details, products, orders and order items are stored separately so customer information does not have to be repeated for every purchase. Order items retain the price at the time of sale.

## Setup

Install MySQL 8 and MySQL Workbench, then connect to your local server. Open and execute these files in order:

1. `schema.sql` — creates the `shop` database, tables, constraints and index.
2. `seed.sql` — inserts sample data. This resets the demo tables; use a disposable database.
3. `queries.sql` — reports customer spending and total revenue, and shows a query plan with `EXPLAIN`.

For an optional CSV export, open a terminal in this folder:

```sh
python -m pip install -r requirements.txt
```

Set `DB_PASSWORD` to your local MySQL password in the terminal (PowerShell: `$env:DB_PASSWORD="your-password"`; macOS/Linux: `export DB_PASSWORD="your-password"`). Set `DB_USER` if your username is not root. Then run:

```sh
python export_local.py
```

This writes `revenue.csv`.

## Expected results

The sample data contains 3 customers, 3 products, 3 orders and 4 order items, totaling $290. The customer/date index is included to support filtered lookups; no measured speed improvement is claimed.

This repository is a local MySQL demonstration, not an AWS deployment. The expected results are calculated from the seed data; MySQL execution has not yet been verified here.
