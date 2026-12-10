# MOVIN Software Platform

A React + Vite customer-facing MOVIN website starter connected to the existing Supabase project.

## Included
- Responsive MOVIN-branded website and 11-product catalog
- Informational monthly/yearly/lifetime pricing (no checkout/payment code)
- Supabase email/password registration, login, and password reset
- MOVIN HQ dashboard reading the existing `movin-api` account overview
- License, update, and MOVIN Cloud views
- Admin route scaffold protected by existing Supabase RLS (price editing/release publishing still needs a server-side admin implementation)
- `.env.example` with public Supabase configuration only

## Run locally
1. Install Node.js 20 or newer.
2. Copy `.env.example` to `.env`.
3. Set `VITE_SUPABASE_ANON_KEY` to the project's publishable/anon key. Never use a service-role key in a browser app.
4. Run `npm install`.
5. Run `npm run dev`.

## Existing backend
Supabase project: `jchmuwtpmlzwzekrzknn`
- `movin-api` Edge Function
- `movin-cloud` Edge Function
- Existing product, entitlement, license, release, profile, and cloud tables
- `movin_product_pricing` was added by migration `movin_public_catalog_pricing`. It is initialized with null prices; enter actual prices in the database/admin tooling when confirmed.

## Important limitations
- No Stripe, Shopify checkout, payment capture, subscription creation, or payment webhooks are implemented.
- No DNS or hosting deployment is performed by this source package.
- Product prices intentionally show "To be announced" until actual values are entered.
- Product download buttons are not shown unless a verified release is available through the existing authenticated API.
- The admin route is a protected starter view; complete server-side product/pricing/release management is still required.
- Do not grant admin status from the browser. Set trusted `app_metadata.role=admin` only through a secure administrative process.
- Before production, configure Supabase Auth redirect URLs for the final domain, SMTP/email sender, legal pages, rate limits, monitoring, and a verified deployment pipeline.

## Admin and support additions
- The admin console now calls the existing server-side `admin.overview` action before showing price editing. Price writes are additionally restricted by the `Admins manage product pricing` RLS policy.
- Admins can edit informational monthly, yearly, and lifetime values for all software products. Empty values remain “To be announced”.
- Signed release download links are requested from the existing `download.sign` API action; no storage URLs are hardcoded.
- Signed-in users can submit support tickets through the existing `support.create` API action.
- Netlify configuration and a deployment checklist are included. A separate Netlify site and a connected source repository are still required.
