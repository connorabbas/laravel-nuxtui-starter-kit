---
paths:
  - app/Providers/FortifyServiceProvider.php
---

# Providers

## Allow Fortify workflow flash notifications
This provider may call `Inertia::flash()` for Fortify workflow notifications such as two-factor setup. Keep this as a narrow framework-integration exception to the normal controller-driven notification rule; session `status` remains reserved for Fortify authentication and verification state.
