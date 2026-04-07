# RailsFastTrack

RailsFastTrack is an opinionated Rails starter kit built around a Rails + Inertia.js + Vue workflow.

If you are using this as a starter template, plan to replace `RailsFastTrack` references with your own app name and review the default email setup, which is currently configured around Postmark in production.

## Stack

- Rails 8
- Inertia Rails + Vue 3
- Vite
- Tailwind CSS v4
- shadcn-vue
- Devise
- PostgreSQL
- GoodJob
- Minitest
- Pay + Stripe

## Local Development

Install dependencies:

```sh
bundle install
npm install
```

Set up Rails credentials:

This repo uses Rails encrypted credentials. The checked-in [`config/credentials.yml.enc`](config/credentials.yml.enc) is encrypted with the original app's `master.key`, so after cloning you should generate your own key and credentials file for local development.

1. Remove the existing encrypted credentials file if you do not have the matching key:

```sh
rm config/credentials.yml.enc
```

2. Generate a new `config/master.key` and new encrypted credentials file:

```sh
bin/rails credentials:edit
```

3. Copy the structure from [`config/credentials.example.yml`](config/credentials.example.yml) into the editor that opens and replace the placeholder values with your own secrets.

The app currently reads these credentials:

```yml
stripe:
  flat_price_id_v1: price_XXXX
  private_key: sk_test_XXXX
  public_key: pk_test_XXXX
postmark:
  api_key: your_postmark_api_key
rails_fast_track:
  site_domain: example.com
cloudflare:
  turnstile:
    site_key: cloudflare_site_key
    secret_key: cloudflare_secret_key
```

4. Keep `config/master.key` out of version control and store it somewhere safe. In deployed environments, provide the same value through `RAILS_MASTER_KEY`.

Set up the database:

```sh
bin/rails db:prepare
```

Run the app:

```sh
bin/dev
```

`bin/dev` starts both Rails and the Vite dev server via [`Procfile.dev`](Procfile.dev).

## Frontend Structure

- Inertia entrypoint: [`app/javascript/entrypoints/inertia.ts`](app/javascript/entrypoints/inertia.ts)
- Shared layout: [`app/javascript/layouts/Layout.vue`](app/javascript/layouts/Layout.vue)
- Inertia pages: [`app/javascript/pages`](app/javascript/pages)
- shadcn-vue primitives: [`app/javascript/components/ui`](app/javascript/components/ui)

The default `@` alias points to [`app/javascript`](app/javascript).

## Backend Notes

- Devise is the authentication layer.
- Shared Inertia props are defined in [`app/controllers/application_controller.rb`](app/controllers/application_controller.rb).
- GoodJob is available for background jobs.
- PostgreSQL is the primary database.
- Production mail delivery is currently configured for Postmark in [`config/environments/production.rb`](config/environments/production.rb). Update that if you use a different provider.
- Search the codebase for `RailsFastTrack` and replace those references with your own product/app name before shipping.

## Checks

Run Ruby tests:

```sh
bin/rails test
```

Run system tests:

```sh
bin/rails test:system
```

Run the full Rails test suite, including system tests:

```sh
bin/rails test:all
```

`bin/rails test` does not run files in [`test/system`](test/system). CI and [`bin/ci`](bin/ci) are configured to run both request/integration tests and system tests.

Run TypeScript checks:

```sh
npm run check
```
