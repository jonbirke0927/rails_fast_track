<template>
  <div class="min-h-screen bg-background text-foreground">
    <Transition name="flash-animation">
      <div v-if="showAlertFlash" class="flash alert">
        {{ $page.props.flash.alert }}
      </div>
    </Transition>
    <Transition name="flash-animation">
      <div v-if="showErrorFlash" class="flash error">
        {{ $page.props.flash.error }}
      </div>
    </Transition>
    <Transition name="flash-animation">
      <div v-if="showNoticeFlash" class="flash notice">
        {{ $page.props.flash.notice }}
      </div>
    </Transition>
    <Transition name="flash-animation">
      <div v-if="showSuccessFlash" class="flash success">
        {{ $page.props.flash.success }}
      </div>
    </Transition>

    <header class="border-b border-border/80 bg-background/75 backdrop-blur-xl">
      <div class="mx-auto flex max-w-6xl items-center justify-between gap-4 px-4 py-4 sm:px-6 lg:px-8">
        <Button as-child variant="ghost" class="px-3 text-sm font-semibold tracking-tight text-foreground hover:bg-accent hover:text-accent-foreground">
          <Link href="/">
            RailsFastTrack
          </Link>
        </Button>

        <div class="flex items-center gap-2">
          <ModeToggle />
          <Button v-if="isSignedIn" as-child size="sm">
            <Link href="/my_profile">
              My Profile
            </Link>
          </Button>

          <template v-else>
            <Button as-child variant="ghost" size="sm">
              <Link href="/users/sign_in">
                Sign in
              </Link>
            </Button>

            <Button as-child size="sm">
              <Link href="/users/sign_up">
                Sign up
              </Link>
            </Button>
          </template>
        </div>
      </div>
    </header>

    <main>
      <div class="min-h-[calc(100vh-73px)]">
        <slot />
      </div>
    </main>

    <footer class="border-t border-border/70 bg-background/70 backdrop-blur-xl">
      <div class="text-muted-foreground mx-auto flex max-w-6xl flex-col items-start justify-between gap-2 px-4 py-3 text-xs sm:flex-row sm:items-center sm:px-6 lg:px-8">
        <p>
          Created by
          <a
            href="https://x.com/itsanotherjon"
            target="_blank"
            rel="noopener noreferrer"
            class="underline-offset-4 transition-colors hover:text-foreground hover:underline"
          >
            @itsanotherjon
          </a>
        </p>
      </div>
    </footer>
  </div>
</template>

<script setup>
import { Link, usePage } from '@inertiajs/vue3'
import { computed, ref, watch, onMounted } from 'vue'
import { Button } from '@/components/ui/button'
import ModeToggle from '@/components/ModeToggle.vue'

const page = usePage()
const isSignedIn = computed(() => Boolean(page.props.current_user?.email))

const showNoticeFlash = ref(false)
const showAlertFlash = ref(false)
const showErrorFlash = ref(false)
const showSuccessFlash = ref(false)

onMounted(() => {
  if (page.props.flash.notice) {
    showNoticeFlash.value = true
    setTimeout(() => {
      showNoticeFlash.value = false
    }, 4000)
  }

  if (page.props.flash.alert) {
    showAlertFlash.value = true
    setTimeout(() => {
      showAlertFlash.value = false
    }, 4000)
  }

  if (page.props.flash.error) {
    showErrorFlash.value = true
    setTimeout(() => {
      showErrorFlash.value = false
    }, 4000)
  }

  if (page.props.flash.success) {
    showSuccessFlash.value = true
    setTimeout(() => {
      showSuccessFlash.value = false
    }, 4000)
  }
})


watch(() => page.props.flash.notice, (val) => {
  if (val) {
    showNoticeFlash.value = true
    setTimeout(() => {
      showNoticeFlash.value = false
    }, 4000)
  }
})

watch(() => page.props.flash.alert, (val) => {
  if (val) {
    showAlertFlash.value = true
    setTimeout(() => {
      showAlertFlash.value = false
    }, 4000)
  }
})

watch(() => page.props.flash.error, (val) => {
  if (val) {
    showErrorFlash.value = true
    setTimeout(() => {
      showErrorFlash.value = false
    }, 4000)
  }
})

watch(() => page.props.flash.success, (val) => {
  if (val) {
    showSuccessFlash.value = true
    setTimeout(() => {
      showSuccessFlash.value = false
    }, 4000)
  }
})
</script>
