---
paths:
  - 'app/Http/Middleware/**'
---

# Middleware

## Align the shared authenticated user contract
The shared Inertia `auth.user` prop is `App\Data\UserData|null`. Keep `HandleInertiaRequests` and the frontend Inertia type declarations aligned when the authenticated user payload changes.
