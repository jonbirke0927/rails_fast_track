<template>
  <Head title="Create Account">
    <link rel="preconnect" href="https://challenges.cloudflare.com">
  </Head>

  <div class="mx-auto flex min-h-screen w-full max-w-md items-center justify-center px-4 py-10">
    <div class="w-full space-y-6">
      <AuthLogoLink />

      <Card class="w-full">
        <CardHeader>
          <CardTitle>Create your account</CardTitle>
          <CardDescription>Sign up to get started with RailsFastTrack.</CardDescription>
        </CardHeader>

        <CardContent>
          <form class="space-y-4" @submit.prevent="submit">
            <Field :data-invalid="Boolean(form.errors.email)">
              <FieldLabel for="registration-email">Email</FieldLabel>
              <FieldContent>
                <Input
                  id="registration-email"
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
              <FieldLabel for="registration-password">Password</FieldLabel>
              <FieldContent>
                <Input
                  id="registration-password"
                  v-model="form.password"
                  type="password"
                  autocomplete="new-password"
                  required
                  :aria-invalid="Boolean(form.errors.password)"
                />
                <FieldDescription v-if="minimum_password_length">
                  Minimum {{ minimum_password_length }} characters
                </FieldDescription>
              </FieldContent>
              <FieldError :errors="[form.errors.password]" />
            </Field>

            <Field :data-invalid="Boolean(form.errors.password_confirmation)">
              <FieldLabel for="registration-password-confirmation">
                Confirm password
              </FieldLabel>
              <FieldContent>
                <Input
                  id="registration-password-confirmation"
                  v-model="form.password_confirmation"
                  type="password"
                  autocomplete="new-password"
                  required
                  :aria-invalid="Boolean(form.errors.password_confirmation)"
                />
              </FieldContent>
              <FieldError :errors="[form.errors.password_confirmation]" />
            </Field>

            <Field :data-invalid="Boolean(form.errors.turnstile_token)">
              <FieldContent>
                <div
                  ref="turnstileContainer"
                  class="cf-turnstile"
                />
              </FieldContent>
              <FieldError :errors="[form.errors.turnstile_token]" />
            </Field>

            <Button type="submit" :disabled="!canSubmit" block>
              {{ form.processing ? 'Creating…' : 'Create account' }}
            </Button>
          </form>

          <FlashMessages class="mt-4" />

          <nav class="mt-6 flex flex-col gap-2 text-sm text-slate-700 dark:text-slate-300">
            <Link
              v-if="routes.sign_in"
              :href="routes.sign_in.url"
              class="underline underline-offset-4"
            >
              Already have an account? Sign in
            </Link>
            <Link
              v-if="routes.forgot_password"
              :href="routes.forgot_password.url"
              class="underline underline-offset-4"
            >
              Forgot your password?
            </Link>
          </nav>
        </CardContent>
      </Card>
    </div>
  </div>
</template>

<script setup>
import { Head, Link, useForm } from '@inertiajs/vue3'
import { computed, nextTick, onBeforeUnmount, onMounted, ref } from 'vue'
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
  FieldDescription,
  FieldError,
  FieldLabel,
} from '@/components/ui/field'
import AuthLogoLink from '@/components/AuthLogoLink.vue'

const props = defineProps({
  routes: Object,
  minimum_password_length: Number,
  user: {
    type: Object,
    default: () => ({}),
  },
  turnstile_site_key: {
    type: String,
    default: '',
  },
})

const turnstileSiteKey = computed(() => props.turnstile_site_key)
const turnstileScriptId = 'cf-turnstile-script'
const turnstileReady = ref(false)
const turnstileContainer = ref(null)
const turnstileWidgetId = ref(null)
const turnstileRequired = computed(() => turnstileSiteKey.value && turnstileSiteKey.value.length > 0)
const canSubmit = computed(() => (
  !form.processing && (!turnstileRequired.value || (turnstileReady.value && form.turnstile_token))
))

const form = useForm({
  email: props.user.email || '',
  password: '',
  password_confirmation: '',
  turnstile_token: '',
})

form.transform((data) => ({
  user: data,
}))

const submit = () => {
  if (turnstileRequired.value && !form.turnstile_token) return

  form.post(props.routes.create.url, {
    onSuccess: () => form.reset('password', 'password_confirmation'),
  })
}

const renderTurnstile = async () => {
  if (!turnstileRequired.value) {
    turnstileReady.value = true
    return
  }

  await nextTick()

  if (!window.turnstile || !turnstileContainer.value) {
    turnstileReady.value = false
    return
  }

  form.turnstile_token = ''
  turnstileContainer.value.innerHTML = ''

  turnstileWidgetId.value = window.turnstile.render(turnstileContainer.value, {
    sitekey: turnstileSiteKey.value,
    theme: 'light',
    size: 'normal',
    callback: (token) => {
      form.turnstile_token = token
    },
    'expired-callback': () => {
      form.turnstile_token = ''
    },
    'error-callback': () => {
      form.turnstile_token = ''
    },
  })

  turnstileReady.value = true
}

onMounted(() => {
  if (!turnstileRequired.value) {
    turnstileReady.value = true
    return
  }

  if (!document.getElementById(turnstileScriptId)) {
    const script = document.createElement('script')
    script.id = turnstileScriptId
    script.src = 'https://challenges.cloudflare.com/turnstile/v0/api.js'
    script.async = true
    script.defer = true
    script.onload = () => {
      renderTurnstile()
    }
    script.onerror = () => {
      turnstileReady.value = false
    }
    document.head.appendChild(script)
  } else if (window.turnstile) {
    renderTurnstile()
  }
})

onBeforeUnmount(() => {
  if (window.turnstile && turnstileWidgetId.value !== null) {
    window.turnstile.remove(turnstileWidgetId.value)
  }
})
</script>
