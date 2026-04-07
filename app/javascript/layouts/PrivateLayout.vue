<script setup lang="ts">
import AppSidebar from "@/components/AppSidebar.vue"
import { Separator } from "@/components/ui/separator"
import {
  SidebarInset,
  SidebarProvider,
  SidebarTrigger,
} from "@/components/ui/sidebar"
import ModeToggle from "@/components/ModeToggle.vue"
</script>

<template>
  <SidebarProvider class="min-h-screen bg-background text-foreground">
    <AppSidebar />
    <SidebarInset>
      <header class="flex h-16 shrink-0 items-center justify-between gap-2 border-b border-border/80 bg-background/90 p-4 backdrop-blur">
        <div class="flex items-center gap-2">
          <SidebarTrigger class="-ml-1 text-muted-foreground hover:bg-accent hover:text-foreground" />
          <Separator
            orientation="vertical"
            class="bg-border mr-2 data-[orientation=vertical]:h-4"
          />
          <p class="text-base font-medium text-foreground">
            Account
          </p>
        </div>
        <ModeToggle />
      </header>
      <div class="flex flex-1 flex-col gap-4 p-4 pt-4">
        <slot />
      </div>
      <footer class="border-t border-border/70 bg-background/80">
        <div class="text-muted-foreground mx-auto flex w-full flex-col items-start justify-between gap-2 px-4 py-3 text-xs sm:flex-row sm:items-center">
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
    </SidebarInset>
  </SidebarProvider>
</template>
