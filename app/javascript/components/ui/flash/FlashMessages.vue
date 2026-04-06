<template>
  <div v-if="hasMessage" class="space-y-3" v-bind="attrs">
    <Alert v-if="activeFlash.alert" variant="warning">
      <AlertTitle>Heads up</AlertTitle>
      <AlertDescription>
        {{ activeFlash.alert }}
      </AlertDescription>
    </Alert>
    <Alert v-if="activeFlash.notice" variant="success">
      <AlertTitle>Success</AlertTitle>
      <AlertDescription>
        {{ activeFlash.notice }}
      </AlertDescription>
    </Alert>
    <Alert v-if="activeFlash.error" variant="destructive">
      <AlertTitle>Error</AlertTitle>
      <AlertDescription>
        {{ activeFlash.error }}
      </AlertDescription>
    </Alert>
  </div>
</template>

<script setup>
import { usePage } from '@inertiajs/vue3'
import { computed, useAttrs } from 'vue'
import { Alert, AlertDescription, AlertTitle } from '@/components/ui/alert'

defineOptions({
  inheritAttrs: false,
})

const props = defineProps({
  flash: {
    type: Object,
    default: null,
  },
})

const attrs = useAttrs()
const page = usePage()
const activeFlash = computed(() => props.flash ?? page.props.flash ?? {})
const hasMessage = computed(() => !!activeFlash.value?.alert || !!activeFlash.value?.notice || !!activeFlash.value?.error)
</script>
