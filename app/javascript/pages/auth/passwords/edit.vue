<template>
  <Head title="Reset Password" />

  <div class="mx-auto flex min-h-screen w-full max-w-md items-center justify-center px-4 py-10">
    <div class="w-full space-y-6">
      <AuthLogoLink />

      <Card class="w-full">
        <CardHeader>
          <CardTitle>Choose a new password</CardTitle>
        </CardHeader>

        <CardContent>
          <form class="space-y-4" @submit.prevent="submit">
            <input v-model="form.reset_password_token" type="hidden" />

            <Field :data-invalid="Boolean(form.errors.password)">
              <FieldLabel for="reset-password">New password</FieldLabel>
              <FieldContent>
                <Input
                  id="reset-password"
                  v-model="form.password"
                  type="password"
                  autocomplete="new-password"
                  required
                  :aria-invalid="Boolean(form.errors.password)"
                />
              </FieldContent>
              <FieldError :errors="[form.errors.password]" />
            </Field>

            <Field :data-invalid="Boolean(form.errors.password_confirmation)">
              <FieldLabel for="reset-password-confirmation">
                Confirm new password
              </FieldLabel>
              <FieldContent>
                <Input
                  id="reset-password-confirmation"
                  v-model="form.password_confirmation"
                  type="password"
                  autocomplete="new-password"
                  required
                  :aria-invalid="Boolean(form.errors.password_confirmation)"
                />
              </FieldContent>
              <FieldError :errors="[form.errors.password_confirmation]" />
            </Field>

            <Field :data-invalid="Boolean(form.errors.reset_password_token)">
              <FieldError :errors="[form.errors.reset_password_token]" />
            </Field>

            <Button type="submit" :disabled="form.processing" block>
              {{ form.processing ? 'Updating…' : 'Update password' }}
            </Button>
          </form>

          <FlashMessages class="mt-4" />

          <nav class="mt-6 flex flex-col gap-2 text-sm text-slate-700 dark:text-slate-300">
            <Link
              v-if="routes.sign_in"
              :href="routes.sign_in.url"
              class="underline underline-offset-4"
            >
              Return to sign in
            </Link>
            <Link
              v-if="routes.forgot_password"
              :href="routes.forgot_password.url"
              class="underline underline-offset-4"
            >
              Need a new reset link? Request another
            </Link>
          </nav>
        </CardContent>
      </Card>
    </div>
  </div>
</template>

<script setup>
import { Head, Link, useForm } from '@inertiajs/vue3'
import Button from '../../../components/ui/button/Button.vue'
import Card from '../../../components/ui/card/Card.vue'
import CardContent from '../../../components/ui/card/CardContent.vue'
import CardHeader from '../../../components/ui/card/CardHeader.vue'
import CardTitle from '../../../components/ui/card/CardTitle.vue'
import FlashMessages from '../../../components/ui/flash/FlashMessages.vue'
import Input from '../../../components/ui/input/Input.vue'
import {
  Field,
  FieldContent,
  FieldError,
  FieldLabel,
} from '@/components/ui/field'
import AuthLogoLink from '@/components/AuthLogoLink.vue'

const props = defineProps({
  routes: Object,
  reset_password_token: String,
})

const form = useForm({
  password: '',
  password_confirmation: '',
  reset_password_token: props.reset_password_token || '',
})

form.transform((data) => ({
  user: data,
}))

const submit = () => {
  form.put(props.routes.update.url, {
    preserveScroll: true,
    onFinish: () => form.reset('password', 'password_confirmation'),
  })
}
</script>
