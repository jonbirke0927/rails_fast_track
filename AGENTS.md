# AGENTS.md

This repository is a Rails starter kit with a Rails-first backend and an Inertia/Vue frontend. Agents working here should optimize for consistency with the existing stack rather than introducing parallel patterns.

## Core Stack

- Rails 8
- PostgreSQL
- Devise for authentication
- GoodJob for background jobs
- Minitest for backend tests
- Inertia Rails + Vue 3 for the application UI
- Vite for frontend bundling
- Tailwind CSS v4 + shadcn-vue for UI primitives
- Pay + Stripe for billing

## Working Agreements

- Prefer Minitest. Do not introduce RSpec.
- Prefer Inertia pages and shared Vue layout patterns over server-rendered view fragments for app UI.
- Prefer shadcn-vue primitives and theme tokens over one-off component systems.
- Prefer existing Rails conventions before adding service abstractions or custom frameworks.
- Preserve the `@` frontend alias that points at `app/javascript`.

## App Shape

- Inertia entrypoint: `app/javascript/entrypoints/inertia.ts`
- Shared Inertia layout: `app/javascript/layouts/Layout.vue`
- Inertia pages live under `app/javascript/pages`
- Shared UI primitives live under `app/javascript/components/ui`
- Shared Inertia props are defined in `app/controllers/application_controller.rb`
- Routes are defined in `config/routes.rb`

## Frontend Guidance

- New pages should be Vue SFCs under `app/javascript/pages`.
- Default page chrome comes from `app/javascript/layouts/Layout.vue`.
- If you add UI, prefer existing shadcn-vue `Button` and related primitives before creating custom atoms.
- Use Tailwind utility classes and the existing theme tokens: `bg-background`, `text-foreground`, `border-border`, `bg-card`, `text-muted-foreground`, `bg-secondary`, and related dark-mode-aware classes.
- Dark mode is driven by the app theme classes, not `prefers-color-scheme` media queries.

## Backend Guidance

- Devise-backed auth flows already exist under `app/controllers/users`.
- When adding data needed globally in Inertia, share it through `inertia_share` in `ApplicationController`.
- If a feature needs async work, prefer `ApplicationJob` + GoodJob rather than ad hoc background processing.
- Keep PostgreSQL assumptions in mind for queries, schema changes, and local setup.

## Verification

Before closing work, prefer the smallest relevant checks:

- `bin/rails test` for backend changes
- `npm run check` for TypeScript and Vue typing changes
- `bin/dev` when the change affects Rails/Vite integration or page rendering

## Avoid

- Do not add React, RSpec, Sidekiq, or alternative component libraries.
- Do not bypass the Inertia app shell for authenticated product UI without a clear reason.
- Do not hardcode separate light/dark systems when the theme tokens already cover the case.
