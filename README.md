# GODDESS E-Commerce — Updated Local Project

## Run on Windows
1. Extract the ZIP.
2. Open `GODDESS_E-COMMERCE/GODDESS_STORE` in VS Code.
3. Double-click `run.bat`, or run `cmd /k run.bat` from that folder.
4. Open http://127.0.0.1:5000.
5. First administrator setup: http://127.0.0.1:5000/admin/setup (local computer only).
6. Administrator login: http://127.0.0.1:5000/admin/login.

## Included improvements
- Existing GODDESS theme, templates and supplied product imagery retained.
- Unique stable premium product prices in the supplied category ranges.
- Permanent product deletion with order-item history preserved.
- One-time local admin setup with password hashing.
- CSRF checks on POST forms, basic in-process login throttling, HTTP-only SameSite session cookies, 30-minute permanent session lifetime, and safer response headers.
- Shop filters for price, colour, size, stock, search and sorting.
- Admin business metrics, monthly sales summaries, top-selling products, low-stock alerts and CSV export.
- Inventory movement audit records for checkout, manual stock adjustment and cancellations.
- Sequential order status transitions, customer order progress and delivered-order return requests.

## Important limitations
This is a local/demo Flask application, not a fully production-hardened commerce platform. Login throttling is in-memory and resets when the server restarts; for multi-worker hosting use a shared rate-limit store. HTTPS must be configured before setting `SESSION_COOKIE_SECURE=True`. Demo UPI payments are simulations, not real payment processing. Return requests are recorded for admin review; no courier integration or automated refund processing is provided. Email/SMS delivery, OTP, password-reset workflow, PIN-code serviceability API, PDF invoices, external backups and real payment gateway integration are not included.

## Data safety
A backup copy of the supplied database is stored at `backups/goddess_original_backup.db`. The active local database is `goddess.db`. Back up the active database regularly before making upgrades. Do not publish `.goddess_secret`, `goddess.db`, customer data or uploaded private assets.

## Dependencies
Python 3.10+ recommended. Dependencies install through `run.bat` from `requirements.txt`.
