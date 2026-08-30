**Trigger:** Load when building or reviewing frontend/UI code — component architecture, state management, real-time data rendering, or accessibility — beyond per-language syntax idioms.

# Frontend Architecture

Complements `skill_polyglot_coder.md`'s React/JS-TS idiom rows — this file owns component/state architecture decisions, not syntax.

## Component Architecture
- One component, one responsibility; split when a component does layout *and* data-fetching *and* business logic
- Container/presentational split: data-fetching and state live in a container, rendering logic in a presentational component
- Composition over prop-drilling — reach for context/state managers only once prop-drilling actually crosses 3+ levels

## State Management
- Local state by default; lift or centralize only when multiple, non-adjacent components need the same value
- Keep server state (fetched data: cache, loading, error) separate from UI state (toggles, form input) — don't merge them into one store
- Normalize server state by entity ID when the same entity renders in more than one place, to avoid stale duplicate copies

## Real-Time UI (streams, live telemetry)
- Reconcile a websocket/SSE stream into local state through a single subscription point, not one subscription per component
- Debounce or throttle high-frequency updates (e.g., live sensor telemetry) before they trigger a re-render
- Show an explicit stale/disconnected indicator when the stream drops — never let the UI silently freeze on the last-known value without saying so

## Accessibility
- Semantic HTML/ARIA roles before reaching for a custom widget
- Every interactive element reachable and operable by keyboard alone
- Status indicators (e.g., device online/offline) meet color-contrast minimums and don't rely on color alone
