# Relational Database Design
Local MySQL 8 order management demo. Reconstructed educational project, not the original academic AWS submission.

## Architecture
Customers → Orders → Order items ← Products. Primary and foreign keys, unique email, composite line key and customer/date index.

## Run
1. Install MySQL 8 and MySQL Workbench. Connect to your local server.
2. Open and execute schema.sql, seed.sql and queries.sql in that order. Use a disposable `shop` database: seed.sql resets its demo tables.
3. Optional CSV export: install Python 3.10+ and run `python -m pip install -r requirements.txt`. Set DB_PASSWORD in your terminal (PowerShell: `$env:DB_PASSWORD="your-password"`; bash: `export DB_PASSWORD="your-password"`). Set DB_USER if not root. Run `python export_local.py` from this folder.

## Expected results
3 customers, 3 orders, 3 products, 4 order items, $290 revenue. EXPLAIN displays the execution plan; small tables may use scans. No measured speedup is claimed.

## Interview
Why normalize? To reduce redundancy and update anomalies. Why store unit price in order_items? To preserve historical sale price. Why a composite key? To prevent duplicate product lines per order. Why index customer/date? To support filtered lookups. This local version does not deploy AWS.

## Verification
MySQL execution pending on your machine. Expected results calculated from seed data. Add actual screenshots after running.
