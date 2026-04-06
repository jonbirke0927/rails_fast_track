<template>
  <Head title="Edit Profile" />

  <div class="space-y-8 pb-10">
    <FlashMessages />

    <section class="space-y-2">
      <h1 class="text-3xl font-semibold tracking-tight">Account</h1>
      <p class="text-muted-foreground">
        Manage your credentials and keep your account secure.
      </p>
    </section>

    <form class="space-y-8" @submit.prevent="submit">
      <section class="space-y-5 rounded-2xl border border-border bg-card p-6 shadow-sm">
        <div class="space-y-1">
          <h2 class="text-base font-semibold">Login Details</h2>
          <p class="text-muted-foreground text-sm">
            Update your email address and password.
          </p>
        </div>

        <div class="space-y-4">
          <Field :data-invalid="Boolean(form.errors.email)">
            <FieldLabel for="profile-email">Email</FieldLabel>
            <FieldContent>
              <Input
                id="profile-email"
                v-model="form.email"
                type="email"
                autocomplete="email"
                required
                :aria-invalid="Boolean(form.errors.email)"
              />
            </FieldContent>
            <FieldError :errors="[form.errors.email]" />
          </Field>

          <Field :data-invalid="Boolean(form.errors.password)">
            <FieldLabel for="profile-password">New password</FieldLabel>
            <FieldContent>
              <Input
                id="profile-password"
                v-model="form.password"
                type="password"
                autocomplete="new-password"
                :aria-invalid="Boolean(form.errors.password)"
              />
              <FieldDescription>
                Leave blank to keep your current password.
              </FieldDescription>
            </FieldContent>
            <FieldError :errors="[form.errors.password]" />
          </Field>

          <Field :data-invalid="Boolean(form.errors.password_confirmation)">
            <FieldLabel for="profile-password-confirmation">
              Confirm password
            </FieldLabel>
            <FieldContent>
              <Input
                id="profile-password-confirmation"
                v-model="form.password_confirmation"
                type="password"
                autocomplete="new-password"
                :aria-invalid="Boolean(form.errors.password_confirmation)"
              />
            </FieldContent>
            <FieldError :errors="[form.errors.password_confirmation]" />
          </Field>

          <Field :data-invalid="Boolean(form.errors.current_password)">
            <FieldLabel for="profile-current-password">
              Current password
            </FieldLabel>
            <FieldContent>
              <Input
                id="profile-current-password"
                v-model="form.current_password"
                type="password"
                autocomplete="current-password"
                required
                :aria-invalid="Boolean(form.errors.current_password)"
              />
            </FieldContent>
            <FieldError :errors="[form.errors.current_password]" />
          </Field>
        </div>

        <div class="flex justify-end border-t border-border pt-5">
          <Button type="submit" :disabled="form.processing">
            {{ form.processing ? 'Saving…' : 'Save changes' }}
          </Button>
        </div>
      </section>

      <section class="space-y-5 rounded-2xl border border-border bg-card p-6 shadow-sm">
        <div class="space-y-1">
          <h2 class="text-base font-semibold">Account Actions</h2>
          <p class="text-muted-foreground text-sm">
            Cancel changes or permanently delete your account.
          </p>
        </div>

        <div class="bg-muted/30 space-y-4 rounded-lg border p-4">
          <p class="text-muted-foreground text-sm">
            Need to start over? You can cancel your registration or delete your account.
          </p>
          <div class="flex flex-wrap gap-3">
            <Button type="button" variant="secondary" @click="cancelChanges">
              Cancel registration changes
            </Button>
            <Button type="button" variant="destructive" @click="destroyAccount">
              Delete account
            </Button>
          </div>
        </div>
      </section>
    </form>
  </div>
</template>

<script setup>
import { Head, router, useForm } from '@inertiajs/vue3'
import PrivateLayout from '@/layouts/PrivateLayout.vue'
import Button from '../../../components/ui/button/Button.vue'
import FlashMessages from '../../../components/ui/flash/FlashMessages.vue'
import Input from '../../../components/ui/input/Input.vue'
import {
  Field,
  FieldContent,
  FieldDescription,
  FieldError,
  FieldLabel,
} from '@/components/ui/field'

const props = defineProps({
  routes: Object,
  user: {
    type: Object,
    default: () => ({}),
  },
})

defineOptions({
  layout: PrivateLayout,
})

const form = useForm({
  email: props.user.email || '',
  password: '',
  password_confirmation: '',
  current_password: '',
})

form.transform((data) => ({
  user: data,
}))

const submit = () => {
  form.put(props.routes.update.url, {
    preserveScroll: true,
    onFinish: () => form.reset('password', 'password_confirmation', 'current_password'),
  })
}

const cancelChanges = () => {
  router.visit("/connections")
}

const destroyAccount = () => {
  if (props.routes.delete && confirm('Delete your account? This cannot be undone.')) {
    router.delete(props.routes.delete.url)
  }
}
</script>
