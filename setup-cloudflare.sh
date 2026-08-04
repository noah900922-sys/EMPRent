#!/usr/bin/env sh
set -eu
echo "Empire Rentals Cloudflare setup"
npm install
echo "Log in to Cloudflare:"
npx wrangler login
echo "Creating D1 database:"
npx wrangler d1 create empire-rentals
echo
echo "COPY THE database_id ABOVE into wrangler.jsonc, replacing REPLACE_WITH_D1_DATABASE_ID."
echo "Then run:"
echo "  npx wrangler d1 execute empire-rentals --remote --file=./schema.sql"
echo "  npx wrangler secret put SESSION_SECRET"
echo "  npx wrangler secret put ADMIN_PASSWORD"
echo "  npx wrangler deploy"
