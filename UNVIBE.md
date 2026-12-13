# InvoiceDey design standard

## Quality line
InvoiceDey should feel like a dependable financial workspace: calm, precise, legible under real business use, and consistent from the marketing page to the customer-facing invoice.

## Audiences and jobs
- Prospective customers: understand the product and create an account.
- Business owners and operators: create invoices and manage everyday commercial records.
- Team members and approvers: complete assigned work and review requests.
- Customers receiving invoices: understand amounts, due dates and next steps.
- Founder/admin: understand acquisition and product activity.

## Current PR scope
- This PR establishes the marketing homepage, canonical authentication experience, shared type assets and design tokens.
- Existing product modules are being moved to the self-hosted body typeface without blanket component overrides. Remaining module-specific visual refinements and browser QA are follow-on work; do not treat this foundation pass as a completed redesign of every screen.

## Visual direction
- Cool neutral surfaces, deep navy text, restrained blue actions and measured green for positive financial states.
- Newsreader display typography paired with self-hosted Public Sans body typography. Both fonts are stored in the repository and loaded with font-display: swap.
- Flat surfaces, modest radii, quiet tables and clear hierarchy.
- No gradients, glow effects, decorative section numbering, eyebrow labels, badge rows joined by middots, or decorative thick left borders.
- Use spacing and background changes instead of unnecessary dividers.
- Motion should be subtle (150–400ms), limited to opacity/transform, and respect reduced-motion preferences.
- Meet WCAG 2.2 AA contrast for text and controls; verify computed pairs before release.

## Information architecture
- Marketing homepage: product promise, core capabilities, operating workflow, audience fit, account conversion.
- Authentication: dedicated sign-in/registration flow, separate from the marketing homepage.
- App: dashboard, invoicing, customers/suppliers, inventory, POS, accounting, approvals, team/profile.
- Customer: public invoice and payment instructions.
- Founder: acquisition and growth reporting.

## Engineering guardrails
- Preserve Supabase auth, session handling, attribution, database queries, RLS assumptions, invoice tokens, public invoice access and existing business workflows.
- Keep the static HTML/JS deployment model unless a separately approved migration is made.
- Do not remove or rename DOM IDs, data attributes, form names, storage keys, RPC calls or route contracts as part of visual work.
- Apply shared styling incrementally. Test desktop/mobile, keyboard focus, reduced motion, form states, empty states and error states.
