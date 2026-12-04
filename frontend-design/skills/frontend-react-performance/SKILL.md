---
name: frontend-react-performance
description: Use when building, reviewing, or optimizing React, Next.js, or TypeScript web applications to eliminate request waterfalls, shrink client bundles, fix unnecessary re-renders, and preserve clean server/client boundaries.
---

# Frontend React & Web Performance

Optimize in strict impact order: network waterfalls and bundle size dominate user-perceived latency far more than micro-optimizations.

## 1. Eliminate Async Waterfalls (Highest Impact)

- **Parallelize independent fetches:** Never `await` independent requests sequentially. Start promises together and resolve with `Promise.all()` (or `Promise.allSettled()` when partial failure is acceptable).
- **Defer `await` until needed:** In route handlers and Server Components, launch non-dependent async work early and `await` inside the branch that actually consumes the value.
- **Stream with Suspense:** Wrap slow, secondary data regions in `<Suspense fallback={...}>` so the primary shell and critical content render immediately instead of blocking on the slowest query.

## 2. Control Client Bundle Size

- **Keep `'use client'` at the leaves:** Default to Server Components when using RSC/Next.js. Push `'use client'` down to the smallest interactive wrapper instead of marking whole pages or layouts as client components.
- **Avoid barrel-file bloat:** Import directly from specific submodules rather than huge `index.ts` re-exports when tree-shaking is unreliable for icon packs, charting libraries, or component suites.
- **Lazy-load heavy optional UI:** Dynamically import rich text editors, charts, maps, syntax highlighters, and heavy modals only when opened or scrolled into view.
- **Minimize RSC serialization:** Pass only the fields a Client Component renders across the server-to-client boundary—never serialize full database rows, raw logs, or unused nested objects.

## 3. State, Effects & Re-render Hygiene

- **Derive instead of syncing:** Compute derived values during render (`const total = items.reduce(...)`) instead of mirroring props/state in `useEffect` + `setState`.
- **Colocate state:** Keep ephemeral UI state (dropdown open, hover, input draft) inside the component that owns it so keystrokes do not re-render parent trees.
- **Stable callbacks & memoization only where measured:** Memoize expensive calculations or heavy list rows when profiling shows wasted work; do not wrap trivial primitives in `useMemo`/`useCallback`.
- **Clean up async effects:** Cancel in-flight fetches (`AbortController`) or ignore stale responses in `useEffect` so fast navigation or typing never overwrites newer results.

## 4. Rendering & Hydration Safety

- **Prevent layout shift (CLS):** Reserve explicit dimensions (`aspect-ratio`, `width`/`height`, or fixed-height skeletons) for images, charts, and async banners.
- **No hydration mismatches:** Do not read `window`, `localStorage`, `Date.now()`, or `Math.random()` directly inside initial SSR/client render branches; guard client-only values after mount or pass deterministic server props.
- **Use `Map`/`Set` for repeated lookups:** Replace nested `.find()` / `.includes()` loops inside render lists with pre-indexed `Map` or `Set` lookups (`O(1)`).

## 5. Verification Checklist

- Confirm network tab shows parallel requests for independent data (no staircase waterfalls).
- Run production build (`npm run build` / `next build`) and inspect route/chunk sizes for unexpectedly large client bundles.
- Verify zero React hydration warnings or infinite effect loops in browser console.
