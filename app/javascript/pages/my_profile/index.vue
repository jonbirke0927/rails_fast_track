<template>
  <Head title="My Profile" />

  <div class="space-y-8 pb-10">
    <FlashMessages />

    <section class="space-y-2">
      <h1 class="text-3xl font-semibold tracking-tight">My Profile</h1>
      <p class="text-muted-foreground">
        Review your account details and manage your Stripe subscription.
      </p>
    </section>

    <section class="space-y-5 rounded-2xl border border-border bg-card p-6 shadow-sm">
      <div class="space-y-1">
        <h2 class="text-base font-semibold">Account Details</h2>
        <p class="text-muted-foreground text-sm">
          A minimal snapshot of the current signed-in user.
        </p>
      </div>

      <div class="space-y-4">
        <div
          v-for="item in metadata"
          :key="item.label"
          class="flex flex-col gap-1 rounded-lg border border-border/70 bg-muted/20 p-4 sm:flex-row sm:items-center sm:justify-between"
        >
          <span class="text-sm font-medium">{{ item.label }}</span>
          <span class="text-muted-foreground text-sm sm:text-right">{{ item.value }}</span>
        </div>
      </div>
    </section>

    <section class="space-y-5 rounded-2xl border border-border bg-card p-6 shadow-sm">
      <div class="flex flex-col gap-3 sm:flex-row sm:items-start sm:justify-between">
        <div class="space-y-1">
          <h2 class="text-base font-semibold">Stripe</h2>
          <p class="text-muted-foreground text-sm">
          Manage billing or start a subscription with Stripe.
          </p>
        </div>

        <Button v-if="user.subscribed" type="button" variant="outline" class="shrink-0" @click="goToBilling">
          Stripe Billing Portal
        </Button>
        <Button v-else type="button" class="shrink-0" @click="goToCheckout">
          Sign up with Stripe
        </Button>
      </div>

      <div class="rounded-lg border border-border/70 bg-muted/20 p-4">
        <p class="text-sm font-medium">Subscription status</p>
        <p class="text-muted-foreground mt-1 text-sm">
          <span v-if="user.subscribed">Your account already has an active Stripe subscription.</span>
          <span v-else>Your account is not subscribed yet. Use Stripe checkout to activate billing.</span>
        </p>
      </div>
    </section>
  </div>
</template>

<script setup>
import { computed } from 'vue'
import { Head } from '@inertiajs/vue3'
import { Button } from '@/components/ui/button'
import FlashMessages from '@/components/ui/flash/FlashMessages.vue'
import PrivateLayout from '@/layouts/PrivateLayout.vue'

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

defineOptions({
  layout: PrivateLayout,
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

const goToBilling = () => {
  const params = new URLSearchParams({ return_url: window.location.href })
  window.location.assign(`${props.routes.subscriptions.url}?${params.toString()}`)
}

const goToCheckout = () => {
  const params = new URLSearchParams({ return_url: window.location.href })
  window.location.assign(`${props.routes.checkout.url}?${params.toString()}`)
}
</script>
