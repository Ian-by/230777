# PatoTech Systems Website

Responsive business website for PatoTech Systems, Nyeri, Kenya.

## Included
- Responsive marketing website with service sections and product showcase
- Product enquiry links and WhatsApp contact
- Customer enquiry and repair booking forms
- Local demo fallback using browser storage when Supabase is not configured
- Supabase-ready data schema and authenticated admin request dashboard
- Netlify deployment configuration

## Business details
- **Business:** PatoTech Systems
- **Location:** Old Batian Building, Ground Floor, opposite Q Spot Lounge, Nyeri Town
- **Phone / WhatsApp:** 0725 096 952

## Run locally
Open `index.html` in a browser, or serve the folder with a local static web server. The marketing pages work without a backend. In demo mode, submitted requests are stored only in that browser and the site opens WhatsApp so the visitor can contact the business. Demo submissions are not sent to a central database.

## Connect Supabase
1. Create a Supabase project.
2. Open **SQL Editor** and run `supabase/schema.sql`.
3. In `app.js`, set `SUPABASE_URL` and `SUPABASE_ANON_KEY`.
4. In `admin.js`, set the same project URL and anon key.
5. Create an admin account in Supabase Authentication.
6. Open `/admin.html` and sign in.

Only the Supabase **anon/public** key belongs in frontend code. Never publish a service-role key. Review and tighten the sample authenticated-user RLS policies to your own admin-role model before handling real customer data.

## Deploy to Netlify
Import this GitHub repository into Netlify and use the repository root as the publish directory. No build command is required. The included `netlify.toml` configures static publishing and the /admin route.

## Important production notes
- Product images are illustrative image links; confirm actual stock, specifications and prices before advertising an item.
- Add your own approved product photographs and logo before launch.
- The admin dashboard currently lists incoming enquiries and repair requests. Product inventory, quotations, receipts and sales tables are included in the database foundation for the next development phase.
- Test forms, privacy notices, authentication and RLS policies before collecting live customer data.
