# LinkNest

LinkNest is a Rails full-stack application for browser bookmark and tab management.

## Requirements

- Ruby 4.0.2
- Rails 8.1.3, installed through Bundler
- PostgreSQL
- Node.js 24.13.0, recorded in `.node-version`
- Bun 1.3.13

## Local Setup

Install PostgreSQL and create a local database role that can create databases. Then prepare local configuration:

```bash
cp .env.example .env
```

Set `DB_USERNAME` and `DB_PASSWORD` in `.env` for your PostgreSQL role. The development and test database names default to `bookmark_app_development` and `bookmark_app_test`.
The `.env` file is ignored by Git; do not commit local passwords or deployment secrets.

Install dependencies and create or migrate the databases:

```bash
bin/setup --skip-server
```

To prepare the databases again without reinstalling dependencies:

```bash
bin/rails db:prepare
RAILS_ENV=test bin/rails db:prepare
```

## Development

Run Rails and Vite together:

```bash
bin/dev
```

Open <http://localhost:3000>. `Procfile.dev` starts the Rails server and the Vite development server.

## Test And Verification

Run the Rails test suite:

```bash
bin/rails test
```

Run the baseline code and frontend build checks:

```bash
bin/rubocop
bun run lint-fast -- --max-warnings 0
npx tsc --noEmit
bin/vite build
bin/brakeman --quiet --no-pager --exit-on-warn --exit-on-error
bin/bundler-audit
```

Inspect migration status for both local databases when diagnosing setup:

```bash
bin/rails db:migrate:status
RAILS_ENV=test bin/rails db:migrate:status
```

Run the local continuous integration pipeline, including setup, lint, security
scans, frontend checks, and Rails tests:

```bash
bin/ci
```

GitHub Actions executes equivalent baseline jobs for pull requests and pushes to
`main`.
