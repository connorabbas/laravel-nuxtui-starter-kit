---
paths:
  - 'resources/js/components/**'
---

# Components

## Render server-driven flash messages centrally
Server-driven toasts are rendered centrally from `resources/js/components/AppRoot.vue`, and inline flash messages are rendered by `FlashAlerts.vue`. Page-level success callbacks may reset local UI state, but should not duplicate server mutation-success toasts.
