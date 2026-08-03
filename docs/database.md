# TVG Dine database

TVG Dine uses MySQL directly for local development. Docker is intentionally not part of this repository.

## Requirements

- PHP 8.3 or newer with `pdo_mysql`, `intl`, `mbstring`, `curl`, `gd`, `zip` and `bcmath`
- MySQL 8.0 or newer
- Composer 2

The default local database settings are defined in `.env.example`:

```dotenv
DB_CONNECTION=mysql
DB_HOST=127.0.0.1
DB_PORT=3306
DB_DATABASE=tvg_dine
DB_USERNAME=root
DB_PASSWORD=
```

Use a dedicated user and a strong password outside a local development machine.

## Local setup

1. Start MySQL from Laragon, XAMPP, a Windows service, or a normal MySQL installation.
2. Create the database:

   ```sql
   CREATE DATABASE tvg_dine
       CHARACTER SET utf8mb4
       COLLATE utf8mb4_unicode_ci;
   ```

3. Install dependencies and create the local environment file:

   ```powershell
   composer install
   Copy-Item .env.example .env
   php artisan key:generate
   ```

4. Update the `DB_*` values in `.env`, then build the TastyIgniter and TVG schemas:

   ```powershell
   php artisan igniter:up --force
   php artisan db:seed --force
   ```

5. Run the application and tests:

   ```powershell
   php artisan serve
   composer test
   ```

## Import the ready-made SQL file

The repository includes `database/sql/tvg_dine.sql`, containing the complete TastyIgniter and TVG Dine schema plus reference data.

For a fresh local database:

```powershell
mysql -u root -p -e "CREATE DATABASE IF NOT EXISTS tvg_dine CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;"
mysql -u root -p tvg_dine -e "SOURCE database/sql/tvg_dine.sql"
```

The dump contains `DROP TABLE IF EXISTS` statements. Import it into a new or disposable database, not a database containing data that must be preserved.

## Local demo data

Reference data and test data are deliberately separate:

- `TvgReferenceDataSeeder` contains production-safe lookup data and runs through `DatabaseSeeder`.
- `TvgDemoDataSeeder` contains public local credentials and business scenarios for manual testing.
- `database/sql/tvg_dine.sql` does not contain the TVG demo administrator password.

To load or refresh the local demo records, set `TVG_DEMO_DATA_ENABLED=true` in `.env`, then run:

```powershell
php artisan config:clear
php artisan db:seed --class=TvgDemoDataSeeder --force
```

The demo seeder uses stable markers and database upserts, so running it more than once does not create duplicate customers, reservations, waitlist entries, terminals or kitchen stations. It aborts outside the `local` and `testing` environments.

## Schema boundaries

TastyIgniter owns its existing core tables, including:

- `locations`, `customers`, `admin_users`
- `menus`, `ingredients`, `stocks`
- `orders`, `order_menus`, `payments`, `payment_logs`
- `reservations`, `dining_areas`, `dining_sections`, `dining_tables`

Project-specific tables use the `tvg_` prefix. They store IDs pointing to core records but intentionally do not add database foreign keys to vendor-owned tables. This prevents TastyIgniter package upgrades and `igniter:up/down` from being blocked by cross-package constraints. Relationships to other `tvg_` tables do use foreign keys.

## TVG table groups

### Operations, POS and KDS

- Waiting list and table sessions: `tvg_waitlist_entries`, `tvg_table_sessions`
- POS terminals and shifts: `tvg_pos_terminals`, `tvg_cash_shifts`
- Split/merged bills and refunds: `tvg_bills`, `tvg_bill_items`, `tvg_bill_payments`, `tvg_refunds`
- Kitchen stations and timing: `tvg_kitchen_stations`, `tvg_kitchen_station_categories`, `tvg_kitchen_tickets`, `tvg_kitchen_ticket_events`

### Menu, inventory and purchasing

- Nutrition, recipes and combos: `tvg_menu_nutrition`, `tvg_menu_ingredients`, `tvg_menu_combos`, `tvg_menu_combo_items`
- Units and suppliers: `tvg_units`, `tvg_suppliers`, `tvg_supplier_contacts`, `tvg_supplier_items`
- Purchasing: `tvg_purchase_requisitions`, `tvg_purchase_requisition_items`, `tvg_purchase_orders`, `tvg_purchase_order_items`
- Receiving and stock control: `tvg_goods_receipts`, `tvg_goods_receipt_items`, `tvg_stock_transfers`, `tvg_stock_transfer_items`, `tvg_stock_movements`, `tvg_stock_counts`, `tvg_stock_count_items`

`tvg_stock_movements` is the inventory ledger. Stock balances and valuation reports should be derived from posted movements instead of directly overwriting quantities.

### CRM and workforce

- Preferences and membership: `tvg_customer_preferences`, `tvg_membership_tiers`, `tvg_customer_memberships`, `tvg_loyalty_transactions`
- Marketing and recommendations: `tvg_marketing_campaigns`, `tvg_campaign_recipients`, `tvg_customer_recommendations`
- Shifts and HR records: `tvg_shift_templates`, `tvg_staff_shifts`, `tvg_attendance_records`, `tvg_performance_reviews`, `tvg_training_records`

### Delivery, finance and integrations

- Delivery tracking: `tvg_delivery_partners`, `tvg_delivery_jobs`, `tvg_delivery_events`
- Cash and closing: `tvg_cash_movements`, `tvg_daily_closings`, `tvg_payment_reconciliations`
- Accounting export model: `tvg_financial_journals`, `tvg_financial_journal_lines`
- Reliable integrations: `tvg_integration_connections`, `tvg_webhook_deliveries`, `tvg_idempotency_keys`, `tvg_outbox_events`
- Immutable activity history: `tvg_audit_logs`

## Migration rules

- Never edit migration files inside `vendor/`.
- Add schema changes as new timestamped migrations.
- Use `decimal(19, 4)` for money and `decimal(19, 6)` for stock quantities.
- Store all application timestamps consistently; display them using `APP_TIMEZONE`.
- Validate status transitions and prevention of overlapping reservations/shifts in application services and transactions.
- Never run `migrate:fresh`, `igniter:down`, or destructive SQL on a shared or production database.
