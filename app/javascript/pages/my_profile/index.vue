<template>
  <Head title="My Profile" />

  <div class="mx-auto flex w-full max-w-3xl flex-col gap-6 px-4 py-10 sm:px-6 lg:px-8">
    <section class="space-y-2">
      <h1 class="text-3xl font-semibold tracking-tight">My Profile</h1>
      <p class="text-muted-foreground">
        Basic account metadata and subscription status.
      </p>
    </section>

    <Card class="border-border/80">
      <CardHeader>
        <CardTitle>Account details</CardTitle>
        <CardDescription>
          A minimal snapshot of the current signed-in user.
        </CardDescription>
      </CardHeader>
      <CardContent class="space-y-4">
        <div
          v-for="item in metadata"
          :key="item.label"
          class="flex flex-col gap-1 rounded-lg border border-border/70 bg-muted/20 p-4 sm:flex-row sm:items-center sm:justify-between"
        >
          <span class="text-sm font-medium">{{ item.label }}</span>
          <span class="text-muted-foreground text-sm sm:text-right">{{ item.value }}</span>
        </div>
      </CardContent>
    </Card>

    <Card class="border-border/80">
      <CardHeader>
        <CardTitle>Stripe</CardTitle>
        <CardDescription>
          Manage billing or start a subscription with Stripe.
        </CardDescription>
      </CardHeader>
      <CardContent class="flex flex-col gap-4 sm:flex-row sm:items-center sm:justify-between">
        <p class="text-muted-foreground text-sm">
          <span v-if="user.subscribed">Your account already has an active subscription.</span>
          <span v-else>Use Stripe checkout to activate your subscription.</span>
        </p>

        <Button v-if="user.subscribed" as-child variant="secondary">
          <Link :href="routes.subscriptions.url">
            Stripe Billing Portal
          </Link>
        </Button>

        <Button v-else as-child>
          <Link :href="routes.checkout.url">
            Sign up with Stripe
          </Link>
        </Button>
      </CardContent>
    </Card>
  </div>
</template>

<script setup>
import { computed } from 'vue'
import { Head, Link } from '@inertiajs/vue3'
import { Button } from '@/components/ui/button'
import {
  Card,
  CardContent,
  CardDescription,
  CardHeader,
  CardTitle,
} from '@/components/ui/card'

const props = defineProps({
  user: {
    type: Object,
    required: true,
  },
  routes: {
    type: Object,
    required: true,
  },
})

const metadata = computed(() => [
  {
    label: 'Email',
    value: props.user.email || 'Not available',
  },
  {
    label: 'Subscription',
    value: props.user.subscribed ? 'Active' : 'Not active',
  },
  {
    label: 'Confirmed at',
    value: props.user.confirmed_at || 'Not confirmed yet',
  },
  {
    label: 'Current sign in',
    value: props.user.current_sign_in_at || 'Not available',
  },
  {
    label: 'Last sign in',
    value: props.user.last_sign_in_at || 'Not available',
  },
  {
    label: 'Joined',
    value: props.user.created_at || 'Not available',
  },
])
</script>
