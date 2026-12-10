# Deployment checklist

## Current backend
- Supabase project: `jchmuwtpmlzwzekrzknn`
- Existing API: `movin-api` (ACTIVE, version 16)
- Existing cloud function: `movin-cloud` (ACTIVE, version 1)
- `account.overview`, `admin.overview`, `support.create`, and `download.sign` are already implemented by the existing API function.
- Public pricing table: `public.movin_product_pricing` (11 rows verified).

## Frontend deployment
A Git repository for this website is not connected to the current GitHub integration. Do not deploy this source to `MOVINFX/movin-updates`; that repository is reserved for app release metadata.

1. Create a new private GitHub repository for this website and push this project.
2. Create a new Netlify site from that repository (a separate site, not the MOVIN Education site).
3. Build command: `npm run build`
4. Publish directory: `dist`
5. Add the environment variables from `.env.example` in Netlify. Use the Supabase publishable/anon key only. Never add a service-role key to a Vite `VITE_` variable.
6. In Supabase Auth URL configuration, set the production Site URL to `https://movinsoftware.com` after DNS is verified. Add redirect URLs for `https://movinsoftware.com/**`, `https://www.movinsoftware.com/**`, and the temporary Netlify deploy URL during testing.
7. Add `movinsoftware.com` and `www.movinsoftware.com` as custom domains in the new Netlify site. Copy the exact DNS records shown by Netlify into Namecheap Advanced DNS. Do not guess records or point the domain at MOVIN Education.

## Supabase Auth and email
- Configure a verified sender domain and production SMTP provider before enabling customer email verification at scale.
- Keep SMTP/API credentials in provider secret settings or Supabase secrets, never in source code.
- Test registration, email verification, password reset, and allowed redirect URLs before public launch.

## Admin access
- Admin authorization is checked by the server-side `admin.overview` action and the pricing table's RLS policy.
- Grant `app_metadata.role=admin` only using a trusted server-side administrative process. Never let a user set this claim from the browser.

## No payments
- No Stripe checkout, Shopify checkout, payment forms, subscriptions, or payment webhooks are part of this site.
- Prices are informational only until a later authorized payment implementation.

## Verification status
- The Supabase pricing table and its 11 initial rows were verified directly in the connected project.
- The source was not production-built because npm registry access timed out (`EAI_AGAIN`). Run `npm install` and `npm run build` in a network-enabled environment before deployment.
