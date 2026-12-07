---
name: convention-web
description: >
  Web conventions for native HTML, CSS, and JavaScript: semantic structure,
  presentation, behavior, accessibility, and modern browser APIs. Apply when
  reading, writing, or reviewing these languages, or when deciding how to
  structure a browser-native web interface.
user-invocable: false
paths: ["**/*.html", "**/*.htm", "**/*.css", "**/*.js", "**/*.mjs"]
---

# Web conventions

These conventions apply across repositories to browser-native HTML, CSS, and
JavaScript. They do not prescribe a framework or a visual style.

Use the [HTML standard](https://html.spec.whatwg.org/),
[CSS specifications](https://www.w3.org/Style/CSS/), and
[JavaScript reference](https://developer.mozilla.org/en-US/docs/Web/JavaScript)
as references. Follow the project's configured formatter, linter, and
established local conventions for mechanical choices.

## Modern browsers

- Recommend modern, stable web standards and browser APIs over legacy
  techniques and backward-compatibility code. Target current major browsers
  by default; do not assume support for old browser versions.
- Do not add polyfills, transpilation, vendor prefixes, or fallbacks solely
  for older browsers without a stated requirement. Check current browser
  support before relying on a newer feature across the target browsers.
- If an explicit project support requirement conflicts with the modern
  approach, recommend the modern approach and explain the trade-off. Do not
  silently break the supported browsers; ask before changing that requirement.
- Prefer native browser capabilities over a dependency when they meet the
  actual requirements. Add an abstraction or dependency when it solves a
  concrete problem, not for hypothetical reuse.

## Responsibilities

- HTML defines document structure, content, and semantics. CSS controls
  presentation and layout. JavaScript implements behavior and coordinates
  state and interactions.
- Keep each responsibility understandable in isolation. Use separate files
  when that helps, but do not split a small, cohesive feature into files or
  layers solely to satisfy a rule.
- Keep business rules independent of DOM manipulation where they have
  meaningful logic of their own. Avoid coupling presentation to application
  state through fragile DOM structure or CSS class names.
- Use progressive enhancement where practical: start with semantic HTML and
  native behavior, then add CSS and JavaScript. Do not assume every
  application can function without JavaScript.

## HTML

- Use elements for their meaning: landmarks and headings for document
  structure, links for navigation, and buttons for actions. Use native
  controls before recreating their behavior.
- Give each form control an accessible label. Use appropriate input types,
  validation attributes, and helpful error messages. Do not rely on
  placeholder text as a label.
- Provide meaningful alternative text for informative images and empty
  alternative text for decorative images.
- Use ARIA only when native HTML cannot express the needed semantics. Keep
  accessible names and states in sync with the visible interface.
- Keep content in a logical reading and keyboard-navigation order. Do not
  use inline event handlers or presentation attributes for new code.

## CSS

- Use the cascade intentionally. Keep selectors understandable and avoid
  unnecessary specificity, deep selector chains, and `!important`.
- Use custom properties for shared design values. Keep component-specific
  styles close to the components they describe without duplicating shared
  tokens.
- Use modern layout tools such as Grid and Flexbox. Prefer logical properties
  where they make the layout work across writing directions.
- Design for available space and content rather than fixed device sizes.
  Use responsive units and media or container queries where appropriate.
- Preserve visible keyboard focus, readable contrast, and usable text when
  zoomed. Respect `prefers-reduced-motion` for nonessential motion.
- Do not encode meaning in color alone. Do not rely on hover for functionality
  that must also work with touch or a keyboard.

## JavaScript

- Use JavaScript modules, `const` and `let`, and `async`/`await` where they
  make the code clearer. Avoid global state and implicit globals.
- Organize code around features and responsibilities. Keep DOM event
  handling and rendering separate from reusable application logic when that
  separation reduces coupling.
- Keep state explicit and avoid maintaining duplicate sources of truth.
  Update the DOM and accessibility state together when behavior changes.
- Handle failed requests and other expected errors with useful feedback.
  Manage event listeners, timers, and asynchronous work across the lifetime
  of the feature; cancel work when it is no longer needed.
- Treat external data as untrusted. Use `textContent` for text rather than
  inserting untrusted strings as HTML. Validate inputs at trust boundaries;
  client-side validation does not replace server-side validation.
- Use browser APIs directly when they are sufficient. Avoid adding libraries
  for functionality already provided by the target browsers.

## Verification

- Use the project's existing checks and test tools. Test observable behavior
  and meaningful edge cases rather than implementation details.
- Check affected interfaces at relevant viewport sizes and with keyboard
  navigation. Verify accessible names, focus behavior, and error states for
  changed interactions.
- Check browser support for newly used APIs and CSS features against the
  agreed target. Test behavior in supported browsers when the change or
  project requires it.
- Test forms and asynchronous interactions for success and failure. Check
  reduced-motion behavior when adding or changing animation.
