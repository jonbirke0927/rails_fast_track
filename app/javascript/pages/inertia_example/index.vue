<template>
  <Head title="RailsFastTrack" />

  <section class="relative overflow-hidden">
    <div class="absolute inset-0 bg-[radial-gradient(circle_at_top_left,rgba(245,158,11,0.18),transparent_30%),radial-gradient(circle_at_bottom_right,rgba(59,130,246,0.18),transparent_34%),linear-gradient(180deg,rgb(248,250,252)_0%,rgb(241,245,249)_100%)] dark:bg-[radial-gradient(circle_at_top_left,rgba(245,158,11,0.16),transparent_30%),radial-gradient(circle_at_bottom_right,rgba(59,130,246,0.18),transparent_34%),linear-gradient(180deg,rgb(2,6,23)_0%,rgb(15,23,42)_100%)]" />

    <div class="relative mx-auto flex min-h-[calc(100vh-73px)] max-w-6xl items-center px-4 py-16 sm:px-6 lg:px-8">
      <div class="w-full">
        <p class="mb-4 text-sm font-bold uppercase tracking-[0.22em] text-amber-700 dark:text-amber-300">
        Opinionated Rails Starter Kit
      </p>

        <h1 class="max-w-[14ch] text-5xl font-semibold tracking-[-0.05em] text-slate-950 sm:text-6xl lg:text-7xl dark:text-white">
        RailsFastTrack gives you a practical Rails foundation without the usual setup drag.
      </h1>

        <p class="mt-6 max-w-3xl text-lg leading-8 text-slate-700 dark:text-slate-300">
        This repo is an opinionated Rails starter kit that comes equipped with Inertia.js, Vue,
        Postgres, GoodJob, Minitest, shadcn-vue, and Vite.
      </p>

        <div class="mt-8 flex flex-wrap gap-3">
          <span
            v-for="item in stack"
            :key="item"
            class="rounded-full border border-border/80 bg-background/85 px-4 py-2 text-sm font-semibold text-foreground shadow-sm backdrop-blur"
          >
            {{ item }}
          </span>
        </div>

        <div class="mt-10 grid gap-4 lg:grid-cols-[minmax(0,1.3fr)_minmax(0,0.9fr)]">
          <article class="rounded-3xl border border-border/80 bg-card/85 p-6 text-card-foreground shadow-[0_18px_50px_rgba(15,23,42,0.08)] backdrop-blur dark:shadow-[0_18px_50px_rgba(2,6,23,0.45)]">
            <h2 class="text-lg font-semibold">
            What’s included
          </h2>
            <p class="mt-3 leading-7 text-muted-foreground">
            The starter is built for shipping quickly with a Rails backend and a modern Vue
            frontend already wired together, plus background jobs, database defaults, component
            primitives, and frontend tooling in place.
          </p>
            <div class="mt-6 flex flex-wrap gap-3">
              <Button as-child>
                <a href="https://github.com/jonbirke0927" target="_blank" rel="noreferrer">
                  View creator on GitHub
                </a>
              </Button>
              <Button as-child variant="outline">
                <a href="https://x.com/itsanotherjon" target="_blank" rel="noreferrer">
                  Follow @itsanotherjon
                </a>
              </Button>
            </div>
          </article>

          <article class="rounded-3xl border border-border/80 bg-card/85 p-6 text-card-foreground shadow-[0_18px_50px_rgba(15,23,42,0.08)] backdrop-blur dark:shadow-[0_18px_50px_rgba(2,6,23,0.45)]">
            <h2 class="text-lg font-semibold">
            Creator
          </h2>
            <p class="mt-3 leading-7 text-muted-foreground">
            Created by
              <a
                href="https://x.com/itsanotherjon"
                target="_blank"
                rel="noreferrer"
                class="font-semibold text-foreground underline decoration-border underline-offset-4 transition-colors hover:text-amber-700 dark:hover:text-amber-300"
              >
              @itsanotherjon
            </a>.
            You can also find the creator on
              <a
                href="https://github.com/jonbirke0927"
                target="_blank"
                rel="noreferrer"
                class="font-semibold text-foreground underline decoration-border underline-offset-4 transition-colors hover:text-blue-700 dark:hover:text-blue-300"
              >
              GitHub at jonbirke0927
            </a>.
          </p>
            <div class="mt-6 rounded-2xl border border-border/80 bg-secondary/70 p-4">
              <p class="text-sm leading-6 text-secondary-foreground/85">
                This starter is meant to be a strong default: modern frontend ergonomics, a Rails-first backend,
                and a setup that is already ready for product work instead of another round of boilerplate.
              </p>
            </div>
          </article>
        </div>
      </div>
    </div>
  </section>
</template>

<script setup>
import { Head } from '@inertiajs/vue3'
import { Button } from '@/components/ui/button'

const stack = [
  'Rails',
  'Inertia.js',
  'Vue',
  'Postgres',
  'Pay',
  'Stripe',
  'Devise',
  'GoodJob',
  'Minitest',
  'shadcn-vue',
  'Vite',
  'Postmark',
]
</script>