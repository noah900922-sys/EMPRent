# Empire Rentals — Free Cloudflare Deployment

This package moves the newest Empire Rentals website off Replit.

## What remains free

Cloudflare Pages/static assets, Workers, D1 and Workers AI all have free allowances suitable for a small launch. The app receives a shareable HTTPS address similar to:

`https://empire-rentals.<your-workers-subdomain>.workers.dev`

No paid domain is required.

## What is fully functional

- Public equipment website and phone/PWA interface
- Cart, checkout and reservation storage
- Persistent D1 database
- Admin login and persistent admin data
- Inventory, reservations, customers, quotes, maintenance and reports
- Auction Center and Empire Bid Guard
- Cloudflare Workers AI listing parsing and repair-risk analysis
- Sold-price search links
- Optional automatic web-search API integration
- Research cache and audit log

## Honest AI-search limitation

Workers AI can analyze the pasted listing at no cost within Cloudflare’s free allocation, but it does not independently search the entire public web.

Without a search API key, Bid Guard:
1. analyzes the listing,
2. identifies repairs and risk,
3. creates targeted sold-price searches,
4. waits for verified sold prices before calculating a reliable hammer cap.

When `BRAVE_SEARCH_API_KEY` is configured, it can automatically search and load only results with explicit sold-price evidence. Brave currently provides monthly credits, but account requirements and future pricing are controlled by Brave.

The app never fabricates three recent sales.

## Fastest deployment from a computer

1. Create a free Cloudflare account.
2. Install Node.js.
3. Extract this ZIP.
4. Open Terminal/Command Prompt inside the extracted folder.
5. Run:

   `npm install`

   `npx wrangler login`

   `npx wrangler d1 create empire-rentals`

6. Cloudflare prints a `database_id`. Paste it into `wrangler.jsonc`, replacing `REPLACE_WITH_D1_DATABASE_ID`.
7. Run:

   `npx wrangler d1 execute empire-rentals --remote --file=./schema.sql`

   `npx wrangler secret put SESSION_SECRET`

   Enter a long random value.

   `npx wrangler secret put ADMIN_PASSWORD`

   Enter the private admin PIN/password.

   `npx wrangler deploy`

8. Wrangler prints the live shareable website link.

## Optional automatic sold-price web search

Run:

`npx wrangler secret put BRAVE_SEARCH_API_KEY`

Then paste the API key and deploy again:

`npx wrangler deploy`

## Phone-only route

Cloudflare’s D1-backed Worker cannot be deployed by simple drag-and-drop. On a phone, use GitHub:

1. Create a free GitHub repository.
2. Upload all extracted files.
3. Connect that repository in Cloudflare Workers Builds.
4. Create the D1 database and AI binding in Cloudflare.
5. Add the two Cloudflare GitHub repository secrets shown in `.github/workflows/deploy.yml`.

The first computer deployment is considerably easier.

## Security before public launch

- Set a new `ADMIN_PASSWORD`; do not use 1947 publicly.
- Set a long random `SESSION_SECRET`.
- Do not collect payment card or driver-license information in this version.
- Review Wisconsin rental terms and privacy notices before accepting real rentals.
