<template>
  <Head title="Sign In" />

  <div class="mx-auto flex min-h-screen w-full max-w-md items-center justify-center px-4 py-10">
    <div class="w-full space-y-6">
      <AuthLogoLink />

      <Card class="w-full">
        <CardHeader>
          <CardTitle>Sign in to your account</CardTitle>
          <CardDescription>Access your dashboard using your account credentials.</CardDescription>
        </CardHeader>

        <CardContent>
          <form class="space-y-4" @submit.prevent="submit">
            <Field :data-invalid="Boolean(form.errors.email)">
              <FieldLabel for="session-email">Email</FieldLabel>
              <FieldContent>
                <Input
                  id="session-email"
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
              <FieldLabel for="session-password">Password</FieldLabel>
              <FieldContent>
                <Input
                  id="session-password"
                  v-model="form.password"
                  type="password"
                  autocomplete="current-password"
                  required
                  :aria-invalid="Boolean(form.errors.password)"
                />
              </FieldContent>
              <FieldError :errors="[form.errors.password]" />
            </Field>

            <Field
              v-if="can_remember"
              orientation="horizontal"
              class="items-center text-sm text-slate-700 dark:text-slate-300"
            >
              <Checkbox id="session-remember" v-model="form.remember_me" />
              <FieldLabel
                class="font-normal text-slate-700 dark:text-slate-300"
                for="session-remember"
              >
                Remember me
              </FieldLabel>
            </Field>

            <Button type="submit" :disabled="form.processing" block>
              {{ form.processing ? 'Signing in…' : 'Sign In' }}
            </Button>
          </form>

          <FlashMessages class="mt-4" />

          <nav class="mt-6 flex flex-col gap-2 text-sm text-slate-700 dark:text-slate-300">
            <Link
              v-if="can_reset_password"
              :href="routes.password.url"
              class="underline underline-offset-4"
            >
              Forgot your password?
            </Link>
            <Link
              v-if="can_register"
              :href="routes.registration.url"
              class="underline underline-offset-4"
            >
              Create a new account
            </Link>
            <Link
              v-if="routes.resend_confirmation"
              :href="routes.resend_confirmation.url"
              class="underline underline-offset-4"
            >
              Didn't get a confirmation email?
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
import CardDescription from '../../../components/ui/card/CardDescription.vue'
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
import { Checkbox } from '@/components/ui/checkbox'
import AuthLogoLink from '@/components/AuthLogoLink.vue'

const props = defineProps({
  can_reset_password: Boolean,
  can_register: Boolean,
  can_remember: Boolean,
  routes: Object,
})

const form = useForm({
  email: '',
  password: '',
  remember_me: false,
})

form.transform((data) => ({
  user: {
    ...data,
    remember_me: data.remember_me ? 1 : 0,
  },
}))

const submit = () => {
  form.post(props.routes.create.url, {
    onFinish: () => form.reset('password'),
  })
}
</script>
