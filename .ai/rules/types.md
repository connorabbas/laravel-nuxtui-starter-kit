---
paths:
  - 'resources/js/types/**'
---

# Types

## Maintain shared Inertia types and generated Data contracts
Keep shared Inertia props in the hand-authored type modules and expose them through `@inertiajs/core` module augmentation in `globals.d.ts` so `usePage()` is typed globally. Use generated `App.Data.*` types for frontend-facing Data contracts and `LengthAwarePaginator<T>` from `@/types` for paginated props. Do not hand-edit generated declarations or the transformer manifest; regenerate them with `php artisan typescript:transform`.
