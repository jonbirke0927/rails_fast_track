import { createInertiaApp } from '@inertiajs/vue3'
import Layout from '@/layouts/Layout.vue'

const pages = import.meta.glob('../pages/**/*.vue')

createInertiaApp({
  resolve: async (name) => {
    const importPage = pages[`../pages/${name}.vue`]

    if (!importPage) {
      throw new Error(`Unknown Inertia page: ${name}`)
    }

    const page = await importPage()
    const component = page.default

    component.layout ??= Layout

    return component
  },

  defaults: {
    form: {
      forceIndicesArrayFormatInFormData: false,
      withAllErrors: true,
    },
    visitOptions: () => {
      return { queryStringArrayFormat: "brackets" }
    },
  },
}).catch((error) => {
  // This ensures this entrypoint is only loaded on Inertia pages
  // by checking for the presence of the root element (#app by default).
  // Feel free to remove this `catch` if you don't need it.
  if (document.getElementById("app")) {
    throw error
  } else {
    console.error(
      "Missing root element.\n\n" +
      "If you see this error, it probably means you loaded Inertia.js on non-Inertia pages.\n" +
      'Consider moving <%= vite_javascript_tag "inertia" %> to the Inertia-specific layout instead.',
    )
  }
})
