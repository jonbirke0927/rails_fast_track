# RailsFastTrack

RailsFastTrack is an opinionated Rails starter kit built around a Rails + Inertia.js + Vue workflow.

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

Set up the database:

```sh
bin/rails db:prepare
```

Run the app:

```sh
bin/dev
```

`bin/dev` starts both Rails and the Vite dev server via [`Procfile.dev`](/Users/jonbirke/Desktop/projects/rails_fast_track/Procfile.dev).

## Frontend Structure

- Inertia entrypoint: [`app/javascript/entrypoints/inertia.ts`](/Users/jonbirke/Desktop/projects/rails_fast_track/app/javascript/entrypoints/inertia.ts)
- Shared layout: [`app/javascript/layouts/Layout.vue`](/Users/jonbirke/Desktop/projects/rails_fast_track/app/javascript/layouts/Layout.vue)
- Inertia pages: [`app/javascript/pages`](/Users/jonbirke/Desktop/projects/rails_fast_track/app/javascript/pages)
- shadcn-vue primitives: [`app/javascript/components/ui`](/Users/jonbirke/Desktop/projects/rails_fast_track/app/javascript/components/ui)

The default `@` alias points to [`app/javascript`](/Users/jonbirke/Desktop/projects/rails_fast_track/app/javascript).

## Backend Notes

- Devise is the authentication layer.
- Shared Inertia props are defined in [`app/controllers/application_controller.rb`](/Users/jonbirke/Desktop/projects/rails_fast_track/app/controllers/application_controller.rb).
- GoodJob is available for background jobs.
- PostgreSQL is the primary database.

## Checks

Run Ruby tests:

```sh
bin/rails test
```

Run TypeScript checks:

```sh
npm run check
```
