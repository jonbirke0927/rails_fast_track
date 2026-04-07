<script setup lang="ts">
import { computed, type PropType } from "vue"
import { Link as InertiaLink, usePage } from "@inertiajs/vue3"
import { Home, Settings } from "lucide-vue-next"

import NavUser from "@/components/NavUser.vue"
import {
  Sidebar,
  SidebarContent,
  SidebarFooter,
  SidebarGroup,
  SidebarGroupContent,
  SidebarGroupLabel,
  SidebarHeader,
  SidebarMenu,
  SidebarMenuButton,
  SidebarMenuItem,
} from "@/components/ui/sidebar"

const props = defineProps({
  side: {
    type: String as PropType<"left" | "right">,
    default: "left" as const,
  },
  variant: {
    type: String as PropType<"sidebar" | "floating" | "inset">,
    default: "inset" as const,
  },
  collapsible: {
    type: String as PropType<"offcanvas" | "icon" | "none">,
    default: "offcanvas" as const,
  },
  class: {
    type: null,
    default: undefined,
  },
})

const page = usePage()
const currentUser = computed(() => page.props.current_user as {
  email?: string
  subscribed?: boolean
} | undefined)

const user = computed(() => ({
  name: currentUser.value?.email?.split("@")[0] || "My Account",
  email: currentUser.value?.email || "",
  subscribed: Boolean(currentUser.value?.subscribed),
}))

const items = [
  {
    title: "My Profile",
    url: "/my_profile",
    icon: Home,
  },
  {
    title: "Account",
    url: "/users/edit",
    icon: Settings,
  },
]
</script>

<template>
  <Sidebar v-bind="props">
    <SidebarHeader>
      <SidebarMenu>
        <SidebarMenuItem>
          <SidebarMenuButton size="lg" as-child>
            <InertiaLink href="/" class="font-semibold tracking-tight">
              RailsFastTrack
            </InertiaLink>
          </SidebarMenuButton>
        </SidebarMenuItem>
      </SidebarMenu>
    </SidebarHeader>

    <SidebarContent>
      <SidebarGroup>
        <SidebarGroupLabel>Navigation</SidebarGroupLabel>
        <SidebarGroupContent>
          <SidebarMenu>
            <SidebarMenuItem v-for="item in items" :key="item.title">
              <SidebarMenuButton as-child :tooltip="item.title">
                <InertiaLink :href="item.url">
                  <component :is="item.icon" />
                  <span>{{ item.title }}</span>
                </InertiaLink>
              </SidebarMenuButton>
            </SidebarMenuItem>
          </SidebarMenu>
        </SidebarGroupContent>
      </SidebarGroup>
    </SidebarContent>

    <SidebarFooter>
      <NavUser :user="user" />
    </SidebarFooter>
  </Sidebar>
</template>
