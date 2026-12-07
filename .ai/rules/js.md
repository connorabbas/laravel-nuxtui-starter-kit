---
paths:
  - 'resources/js/**'
---

# Js

## Import the generated named route helper
Import `route` from `@/utils/route` in Vue and TypeScript files for named application routes. Do not rely on a global route helper or controller-provided route tables for normal frontend navigation. Regenerate the helper with `php artisan typescript:transform` after route signature changes; do not edit it directly.

## Use Nuxt UI for regular Vue rather than Nuxt app patterns
This is a Laravel Inertia Vue application, not a Nuxt application. Use Nuxt UI components that work in regular Vue apps and reference the Vue component APIs from the Nuxt UI MCP docs rather than Nuxt-only app patterns.

## Nuxt UI action placement
- For cards (including confirmation/action cards) and page-based forms, keep actions in the body, left-aligned with the content or fields (`flex flex-wrap items-center gap-3`). Put the primary action first, followed by secondary or cancel actions using `color="neutral" variant="soft"`. Follow the Profile information form in `resources/js/pages/settings/profile/Edit.vue`. Do not put these action buttons in a footer or make them full-width, except for authentication forms.
- If a secondary action only navigates to another page, render it as a link using `variant="link"` and place it after the primary action in a `flex flex-wrap items-center justify-between gap-3` container. The primary stays on the left and the link on the far right.
- Authentication forms are the full-width exception: Login, Register, Forgot Password, Reset Password, Confirm Password, and Two-Factor Challenge keep their primary submit button in the body with `UButton block`. This exception does not apply to account settings forms or overlay footers.
- Only modals and slideovers use `#footer` for action buttons, right-aligned with consistent spacing. Their footer slots can use `:ui="{ footer: 'flex-wrap justify-end gap-3' }"`.
- In modals and slideovers, put alternative actions before the primary action in DOM order, so the primary action is farthest right. Use `color="neutral" variant="soft"` for secondary/cancel actions and a solid primary action; preserve `color="error"` for destructive primary actions.
- Keep field-level controls (password visibility, copy, add/remove input items), table row actions, navigation lists, and pagination in their contextual positions rather than moving them into an action footer.
- Preserve form submission, validation, loading/disabled states, and keyboard behavior. When an overlay footer submit button is outside its form, associate it using `type="submit"` and `form="<form-id>"`.
