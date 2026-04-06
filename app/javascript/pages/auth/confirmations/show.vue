<template>
  <Head title="Confirmation" />

  <div class="mx-auto flex min-h-screen w-full max-w-xl items-center justify-center px-4 py-10">
    <div class="w-full space-y-6">
      <AuthLogoLink />

      <Card class="w-full">
        <CardHeader>
          <CardTitle>We couldn't confirm your account</CardTitle>
          <CardDescription>
            Please review the details below and request a new confirmation email.
          </CardDescription>
        </CardHeader>

        <CardContent class="space-y-4">
          <ul v-if="errors" class="list-disc space-y-1 pl-6 text-sm text-red-600 dark:text-red-400">
            <li v-for="(message, field) in errors" :key="field">
              {{ message }}
            </li>
          </ul>

          <Button type="button" @click="requestNew" block>
            Request another confirmation email
          </Button>

          <nav class="mt-2 flex flex-col gap-2 text-sm text-slate-700 dark:text-slate-300">
            <Link
              v-if="routes.sign_in"
              :href="routes.sign_in.url"
              class="underline underline-offset-4"
            >
              Return to sign in
            </Link>
            <Link
              v-if="routes.sign_up"
              :href="routes.sign_up.url"
              class="underline underline-offset-4"
            >
              Create a new account
            </Link>
          </nav>
        </CardContent>
      </Card>
    </div>
  </div>
</template>

<script setup>
import { Head, Link, router, usePage } from '@inertiajs/vue3'
import Button from '../../../components/ui/button/Button.vue'
import Card from '../../../components/ui/card/Card.vue'
import CardContent from '../../../components/ui/card/CardContent.vue'
import CardDescription from '../../../components/ui/card/CardDescription.vue'
import CardHeader from '../../../components/ui/card/CardHeader.vue'
import CardTitle from '../../../components/ui/card/CardTitle.vue'
import AuthLogoLink from '@/components/AuthLogoLink.vue'

const props = defineProps({
  routes: Object,
})

const errors = usePage().props.errors

const requestNew = () => {
  if (props.routes?.new) {
    router.visit(props.routes.new.url)
  }
}
</script>
