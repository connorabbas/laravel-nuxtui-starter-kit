---
paths:
  - 'resources/js/pages/**/*.vue'
---

# Pages

## Use global shared props and typed page-specific props
Rely on the `@inertiajs/core` module augmentation in `resources/js/types/globals.d.ts` so `usePage()` automatically includes `SharedPageProps`; do not redeclare shared props or add a generic solely for them. Declare page-specific component props with `defineProps`, using generated `App.Data.*` types for structured payloads and `LengthAwarePaginator<App.Data.FooData>` from `@/types` for paginated Data objects.
