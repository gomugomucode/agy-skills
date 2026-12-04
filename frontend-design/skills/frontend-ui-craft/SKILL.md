---
name: frontend-ui-craft
description: Use when building or redesigning web pages, dashboards, landing pages, forms, or UI components and you want distinctive visual craft, accessible interactions, and intentional layout rather than generic boilerplate UI.
---

# Frontend UI Craft

Build interfaces that feel deliberately designed for the product's domain, audience, and content—never generic template output.

## 1. Define the Visual Contract Before Writing Code

Before generating markup or CSS, establish four concrete decisions:

1. **Purpose & Primary Action:** Identify the single most important user task on the screen and make its visual path unmistakable.
2. **Aesthetic Direction:** Pick one clear register that fits the domain (e.g., *editorial print*, *crisp technical instrument*, *warm tactile utility*, *high-contrast minimalist*) and keep every element consistent with it.
3. **Tokenized Palette (4–6 CSS variables):** Define `--bg`, `--surface`, `--surface-elevated`, `--text`, `--text-muted`, and 1–2 intentional `--accent` tokens. Avoid default purple-indigo gradients on white cards.
4. **Typography Pairing:** Pair an expressive display or heading typeface with a highly readable body font (and `tabular-nums` + monospace for metrics, timestamps, IDs, or code). Do not default to `Inter` everywhere with uniform weights.

## 2. Layout & Spatial Discipline

- **Visual hierarchy over uniform grids:** Give the primary focus area clear scale or structural emphasis while keeping secondary controls quiet.
- **Avoid decorative card soup:** Do not wrap every 2-line stat or bullet point in an identical rounded box with a soft shadow and a tiny icon. Use whitespace, subtle hairline dividers (`1px`), and typographic contrast first.
- **Consistent spacing scale:** Stick to a rhythmic spacing scale (e.g., 4px/8px multiples) with generous breathing room around headings and dense groupings inside data tables or toolbars.
- **Responsive from mobile up:** Verify layouts at `375px`, `768px`, and `1280px+` without horizontal overflow, clipped text, or overlapping fixed headers.

## 3. Complete Interactive States & Accessibility Floor

Every interactive feature must implement all states cleanly:

- **States:** `default`, `hover`, `focus-visible`, `active`, `disabled`, `loading` (skeleton or inline spinner preserving layout height), `empty` (clear next step), and `error` (actionable message near the failing control).
- **Keyboard & Focus:** Every button, link, tab, dialog, and menu must be keyboard-navigable with a visible `:focus-visible` outline. Never remove `outline` without replacing it.
- **Contrast & Semantics:** Use semantic HTML (`<button>`, `<nav>`, `<main>`, `<label for>`, `<dialog>`) instead of clickable `<div>`s, and meet WCAG AA contrast (`>= 4.5:1` for body text, `>= 3:1` for large text and UI controls).
- **Motion Restraint:** Use transitions (`150–250ms` `ease-out`) only to clarify state changes or spatial continuity, and respect `@media (prefers-reduced-motion: reduce)`.

## 4. Verification Before Finishing

- Inspect rendered output in a browser or dev server across desktop and mobile widths.
- Tab through interactive controls to confirm focus order, focus visibility, and Escape/Enter behavior.
- Check both light and dark modes (if supported) to verify surface separation, border visibility, and text contrast.
