# TVG Dine API and Swagger UI

The project publishes a versioned OpenAPI contract for the TVG-specific API. Swagger UI is served from local assets, so it does not depend on a CDN and does not require Docker.

## Local URLs

Start Laravel:

```powershell
php artisan serve
```

Then open:

- Swagger UI: `http://127.0.0.1:8000/api/docs`
- OpenAPI YAML: `http://127.0.0.1:8000/api/openapi.yaml`
- Health check: `http://127.0.0.1:8000/api/tvg/v1/health`

The API contract uses `/api/tvg/v1` so later breaking changes can be introduced under a new version without changing existing clients.

## Install and build the UI assets

```powershell
npm ci
npm run production
```

`swagger-ui-dist` is copied from `node_modules` to `public/tvg/swagger-ui`. Do not replace these files with CDN URLs; keeping them local makes development and deployment reproducible.

## Implementation status

Every operation in `openapi.yaml` has `x-implementation-status`:

- `implemented`: the TVG endpoint exists and can be called now.
- `core`: the endpoint is supplied by TastyIgniter and is documented for authentication compatibility.
- `planned`: the API contract is agreed, but the controller and application service still need to be implemented.

At this stage, `/api/tvg/v1/health` is implemented. The reservation, waiting-list, POS, billing, refund and KDS operations are deliberately marked `planned`; Swagger's **Try it out** will return `404` until those application modules are implemented.

## Authentication and request context

TastyIgniter's `POST /api/token` issues a Sanctum bearer token. Paste the token into Swagger UI's **Authorize** dialog for protected TVG endpoints.

TVG operations also define request headers for application context:

- `X-Outlet-Id`: the outlet/location in which the request is performed.
- `X-Terminal-Id`: the POS terminal, required only for terminal-sensitive operations.
- `Idempotency-Key`: a unique key for payment and other retryable write requests.
- `X-Request-Id`: an optional caller-provided trace identifier.

These headers are part of the contract. Middleware for outlet authorization, token abilities and idempotency must be implemented before the planned operations are exposed.

## Production safety

Swagger UI is enabled by default only outside production. The example environment intentionally does not force this value, so changing `APP_ENV` to `production` cannot accidentally leave the documentation public. To expose it explicitly, set:

```dotenv
TVG_API_DOCS_ENABLED=true
```

For production, keep `APP_DEBUG=false`. API documentation should normally be restricted to trusted staff or an internal network even when it is enabled.

The asset build requires development dependencies. A deployment pipeline should run `npm ci` and `npm run production` in its build stage before pruning development dependencies.

## Contract conventions

- Timestamps are ISO 8601 strings with a timezone offset.
- Monetary amounts are decimal strings, not floating-point JSON numbers.
- Collection responses include `data`, `meta` and `links`.
- TVG errors use a stable `error.code`, `error.message`, optional field details and a request ID.
- Status changes are explicit actions rather than arbitrary updates, so invalid workflow transitions can be rejected consistently.

Edit [`openapi.yaml`](openapi.yaml) first when designing a new endpoint, then implement the route, validation, authorization, service and tests to match the contract.
