# PatoTech Systems Website

The website frontend is a **single self-contained HTML file**: `index.html`. Its CSS and JavaScript, including the repair booking form and admin dashboard, are embedded in that file.

## Included
- Responsive PatoTech Systems business website
- Service and illustrative product image sections
- WhatsApp enquiries and product enquiries
- Repair booking form
- Customer enquiry form
- Admin sign-in and request dashboard (Supabase)
- Supabase database schema in `supabase/schema.sql`

## Business details
- PatoTech Systems
- Old Batian Building, Ground Floor, opposite Q Spot Lounge, Nyeri Town
- Phone / WhatsApp: 0725 096 952

## Use the single HTML file
Download or open `index.html` in a browser. The public website can be previewed without a backend. When Supabase is not configured, form submissions are saved only in the visitor's browser and a WhatsApp message is opened; they are not centrally stored.

## Activate Supabase
1. Create a Supabase project.
2. Run `supabase/schema.sql` in the Supabase SQL Editor.
3. Open `index.html` and search for `const SUPABASE_URL` and `const SUPABASE_ANON_KEY`. There are two sets of these constants in the embedded scripts: one for public forms and one for the admin panel. Add your project URL and anon/public key to both.
4. Create an admin user in Supabase Authentication.
5. Open the website and choose **Admin** in the footer to sign in.

Never put a Supabase service-role key in this public HTML file. The example authenticated-user database policies should be tightened to your own admin-role model before collecting real customer data.

## Publish
Import this GitHub repository into Netlify and set the publish directory to the repository root (`.`). No build command is required. The main site is served from `index.html`.

## Notes
- Product images are illustrative online images, not a live stock feed. Confirm stock, specifications and prices before advertising products.
- Replace the illustrative images with approved PatoTech photographs when available.
- Product inventory, quotation generation and sales receipts are not yet implemented as interactive admin modules; the database schema provides starter tables for future development.
