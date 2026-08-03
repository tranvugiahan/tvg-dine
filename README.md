# TVG Dine

TVG Dine is a restaurant management platform developed by **Team 2 - Restaurant Solutions Team**. It extends TastyIgniter with the operational, financial and integration capabilities required for single-outlet and multi-outlet restaurants.

The repository uses a normal MySQL installation for local development. Docker is intentionally not included because containerization and deployment are managed by a separate team.

## Project status

TVG Dine is currently in the foundation and API-contract stage.

| Area | Status |
| --- | --- |
| Laravel 12 and TastyIgniter 4 integration | Ready |
| MySQL core schema | Ready |
| TVG-specific schema | Ready - 56 `tvg_` tables |
| OpenAPI 3.1 contract and Swagger UI | Ready |
| Database health endpoint | Implemented |
| TVG reservation, waiting-list, POS, billing, refund and KDS APIs | Planned in the OpenAPI contract |
| Remaining business modules and user interfaces | Planned |

Operations marked `planned` in Swagger describe the agreed API contract but do not have controllers yet.

## Product scope

| Domain | Modules |
| --- | --- |
| Guest operations | Reservation Management, Waiting List, Table Availability |
| Restaurant operations | Point of Sale, Table Management, Kitchen Display System |
| Catalog and supply | Menu Management, Inventory and Purchasing |
| Customer and workforce | CRM, Loyalty, Staff and Shift Management |
| Ordering | Online Ordering, QR Ordering, Takeaway and Delivery |
| Management | Reporting and Analytics, Financial Management, Audit and Logs |
| Platform | API and Integrations, Multi-Outlet Management |

## Technology stack

- PHP 8.3+
- Laravel 12
- TastyIgniter 4.3
- MySQL 8.0+
- Laravel Sanctum
- OpenAPI 3.1 and Swagger UI
- Laravel Mix for local frontend asset builds

## Requirements

- PHP 8.3 or newer with `pdo_mysql`, `intl`, `mbstring`, `curl`, `gd`, `zip` and `bcmath`
- MySQL 8.0 or newer
- Composer 2
- Node.js and npm

## Local installation

### 1. Create the environment file

```powershell
Copy-Item .env.example .env
```

Update the MySQL connection in `.env` if your local credentials differ:

```dotenv
DB_CONNECTION=mysql
DB_HOST=127.0.0.1
DB_PORT=3306
DB_DATABASE=tvg_dine
DB_USERNAME=root
DB_PASSWORD=
```

Never commit `.env` or real credentials.

### 2. Install dependencies

```powershell
composer install
npm ci
php artisan key:generate
```

### 3. Create the database

Run the following statement in MySQL Workbench, phpMyAdmin or the MySQL client:

```sql
CREATE DATABASE tvg_dine
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;
```

Choose one of the following setup methods.

#### Option A - Build from migrations

```powershell
php artisan igniter:up --force
php artisan db:seed --force
```

#### Option B - Import the development SQL snapshot

From the project root, run the following in a terminal where the MySQL client is available in `PATH`:

```powershell
mysql -u root -p tvg_dine -e "SOURCE database/sql/tvg_dine.sql"
```

You may also import the file with MySQL Workbench or phpMyAdmin. The SQL snapshot contains `DROP TABLE IF EXISTS` statements and TastyIgniter starter/demo records. Import it only into a new or disposable database, never over production data.

See the [database guide](docs/database.md) for schema boundaries, table groups and migration rules.

### Optional local demo data

The project-owned demo seeder is separate from the production-safe reference seeder and the SQL snapshot. Enable it only in a local `.env` file:

```dotenv
TVG_DEMO_DATA_ENABLED=true
```

Then run:

```powershell
php artisan config:clear
php artisan db:seed --class=TvgDemoDataSeeder --force
```

The command can be run again safely. It updates the same marked demo records instead of creating duplicates. It creates:

- TVG Dine Restaurant in Ho Chi Minh City with VND as the default currency
- one super administrator and three customers
- two upcoming reservations and two waiting-list entries
- one POS terminal and two kitchen stations
- the existing TastyIgniter starter menu and dining tables remain unchanged

Local test credentials:

| Account | Login URL | Email | Password |
| --- | --- | --- | --- |
| Administrator | `http://127.0.0.1:8000/admin/login` | `admin@tvgdine.test` | `TvgDine@2026!` |
| Customer | `http://127.0.0.1:8000/login` | `customer@tvgdine.test` | `Customer@2026!` |

These credentials are public development fixtures. Never enable this seeder or reuse these passwords in staging or production. The seeder aborts unless both the environment is `local`/`testing` and `TVG_DEMO_DATA_ENABLED=true`.

### 4. Build assets

```powershell
npm run production
```

This also publishes the local Swagger UI assets under `public/tvg/swagger-ui`.

### 5. Start the application

```powershell
php artisan serve
```

Local endpoints:

- Application: `http://127.0.0.1:8000`
- Administration: `http://127.0.0.1:8000/admin`
- Swagger UI: `http://127.0.0.1:8000/api/docs`
- OpenAPI YAML: `http://127.0.0.1:8000/api/openapi.yaml`
- API health check: `http://127.0.0.1:8000/api/tvg/v1/health`

## API development

TVG-specific endpoints use the versioned prefix:

```text
/api/tvg/v1
```

TastyIgniter supplies `POST /api/token` for issuing Sanctum bearer tokens. Swagger operations use `x-implementation-status` to distinguish between:

- `implemented`: available TVG endpoint.
- `core`: endpoint supplied by TastyIgniter.
- `planned`: contract agreed, implementation pending.

Read the [API and Swagger guide](docs/api/README.md) before implementing a new endpoint. The source contract is [docs/api/openapi.yaml](docs/api/openapi.yaml).

## Testing

Run the complete PHP test suite:

```powershell
composer test
```

Check formatting for the PHP files you change, for example:

```powershell
vendor\bin\pint --test app\Http\Controllers\Api\HealthController.php
```

Tests currently cover the admin login page, Swagger UI, the OpenAPI contract and the live MySQL health check. MySQL must therefore be running during the feature test suite.

## Project structure

```text
app/                    Laravel application code and TVG controllers
config/                 Application and TVG API configuration
database/migrations/    Laravel shell tables and TVG schema migrations
database/seeders/       TVG reference-data seeders
database/sql/           Importable development database snapshot
docs/                   Database and API documentation
extensions/             Future TVG TastyIgniter extensions
public/tvg/             Generated TVG public assets
resources/views/api/    Swagger UI view
routes/api.php           TVG API and documentation routes
tests/                  Unit, contract and feature tests
themes/                 Future TVG Dine theme
```

Installed dependencies live in `vendor/` and `node_modules/`; do not edit them directly.

## Development rules

- Do not modify migration or source files inside `vendor/`.
- Add database changes through new timestamped migrations.
- Prefix project-specific tables with `tvg_`.
- Design or update the OpenAPI contract before implementing an endpoint.
- Protect outlet-scoped operations with explicit authentication, permission and outlet checks.
- Keep secrets out of Git.
- Use focused branch names such as `feature/reservation-management` or `fix/reservation-overlap`.

## Deployment notes

- Docker configuration is owned by the deployment team and is not stored in this repository.
- Point the web server document root to `public/`.
- Set `APP_ENV=production` and `APP_DEBUG=false` in production.
- Swagger UI is disabled by default in production unless `TVG_API_DOCS_ENABLED=true` is set explicitly.
- Run the scheduler and queue workers when asynchronous notifications and integrations are enabled.

## Documentation

- [Database and local setup](docs/database.md)
- [API and Swagger UI](docs/api/README.md)
- [OpenAPI specification](docs/api/openapi.yaml)

## Attribution

TVG Dine is built on [TastyIgniter](https://tastyigniter.com/). The upstream TastyIgniter copyright and MIT license notice are retained in [LICENSE.md](LICENSE.md).
