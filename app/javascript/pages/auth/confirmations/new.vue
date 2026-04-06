<template>
  <Head title="Resend Confirmation" />

  <div class="mx-auto flex min-h-screen w-full max-w-md items-center justify-center px-4 py-10">
    <div class="w-full space-y-6">
      <AuthLogoLink />

      <Card class="w-full">
        <CardHeader>
          <CardTitle>Resend confirmation instructions</CardTitle>
        </CardHeader>

        <CardContent>
          <form class="space-y-4" @submit.prevent="submit">
            <Field :data-invalid="Boolean(form.errors.email)">
              <FieldLabel for="confirmation-email">Email</FieldLabel>
              <FieldContent>
                <Input
                  id="confirmation-email"
                  v-model="form.email"
                  type="email"
                  autocomplete="email"
                  required
                  :aria-invalid="Boolean(form.errors.email)"
                />
              </FieldContent>
              <FieldError :errors="[form.errors.email]" />
            </Field>

            <Button type="submit" :disabled="form.processing" block>
              {{ form.processing ? 'Sending…' : 'Send instructions' }}
            </Button>
          </form>

          <FlashMessages class="mt-4" />

          <nav class="mt-6 flex flex-col gap-2 text-sm text-slate-700 dark:text-slate-300">
            <Link
              v-if="routes.sign_in"
              :href="routes.sign_in.url"
              class="underline underline-offset-4"
            >
              Already confirmed? Sign in
            </Link>
            <Link
              v-if="routes.forgot_password"
              :href="routes.forgot_password.url"
              class="underline underline-offset-4"
            >
              Forgot your password?
            </Link>
            <Link
              v-if="routes.sign_up"
              :href="routes.sign_up.url"
              class="underline underline-offset-4"
            >
              Need an account? Register now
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
})

const form = useForm({
  email: '',
})

form.transform((data) => ({
  user: data,
}))

const submit = () => {
  form.post(props.routes.create.url)
}
</script>
