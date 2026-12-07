---
paths:
  - 'app/Http/Controllers/**'
---

# Controllers

## Transform controller payloads into Data objects
In controllers, transform models and structured Inertia payloads into Data objects before returning them. Simple scalar and list values may remain in the framework-required `Inertia::render(...)` prop map. For paginated props, transform items with paginator `through(...)` and add PHPDoc generics for the transformed paginator type.

## Use Inertia flash for application notifications
For controller-driven application notifications, use `Inertia::flash()` instead of ad hoc Laravel session flash keys. Name keys `<color>_toast` for global toasts and `<color>_alert` for inline alerts, using `success`, `info`, `warning`, or `error`. Unknown prefixes intentionally fall back to `neutral` in the frontend flash utilities.
