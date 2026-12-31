MODA HUB — WEBSITE SETUP
========================

WHAT IS INCLUDED
- index.html: public customer store
- admin.html: private admin sign-in and dashboard
- config.js: Supabase connection settings
- store.js / admin.js: store and admin functionality
- styles.css: responsive design
- supabase-schema.sql: database tables and security policies

IMPORTANT
This is a deployable starter website, not yet a live published store. It needs your own Supabase project and Netlify deployment. Do not share admin password. Never paste a Supabase service_role or secret key into config.js. Use only the anon/publishable key.

PART A — CREATE DATABASE (SUPABASE FREE TIER)
1. Create an account at https://supabase.com and create a new project.
2. Save your database password privately.
3. Open SQL Editor in the Supabase dashboard.
4. Open supabase-schema.sql from this folder, copy all its contents, paste into SQL Editor, and click Run.
5. Open Storage > New bucket. Name it exactly: product-images. Turn Public bucket ON.
6. Open Authentication > Users and create an admin user using your email and a strong password. Disable public sign-ups in Authentication settings so customers cannot create admin accounts.
7. Open Project Settings > API (or Data API / API Keys). Copy Project URL and the anon/publishable key.
8. Edit config.js and replace the two placeholder values:
   supabaseUrl: "https://YOURPROJECT.supabase.co"
   supabaseAnonKey: "YOUR_ANON_OR_PUBLISHABLE_KEY"

PART B — PUBLISH FOR FREE (NETLIFY)
1. Create an account at https://www.netlify.com.
2. In Netlify, choose Add new site > Deploy manually (or drag-and-drop deploy).
3. Drag the contents of this folder (the files, not the ZIP itself) into the deploy area.
4. Netlify will provide a public URL similar to https://your-site-name.netlify.app.
5. Change the site name in Netlify site settings if the name is available.
6. Test the public URL and /admin page.

YOUR TWO LINKS
- Customer link: https://YOUR-SITE-NAME.netlify.app/
  Send this to customers.
- Private admin link: https://YOUR-SITE-NAME.netlify.app/admin.html
  Keep this for yourself. Admin login is still required.

HOW TO ADD PRODUCTS
1. Open the admin link and sign in with the Supabase admin email/password.
2. Add name, PKR price, description, sizes, colours and photo.
3. Click Save product. It appears on the public store.
4. Use Edit/Delete beside a product to manage it.

HOW ORDERS WORK
- Customer opens a product, selects size/colour/quantity and submits name, phone and address.
- Order is saved in Supabase with Pending status.
- Admin opens Orders tab and updates status.
- Contact customer to confirm delivery details.

BEFORE SHARING WIDELY
- Place a test order yourself and verify it appears in Admin > Orders.
- Confirm WhatsApp number and delivery arrangements.
- Add your return/exchange policy, delivery charges and business contact details.
- Free hosting/database/storage have usage limits and terms; heavy traffic or storage may require a paid plan.
- This starter uses a public product-image bucket and public order submission. Do not put secret or sensitive information in product descriptions. Add anti-spam/rate limiting and stronger order validation before large-scale use.
- For a production store, have a developer review the database policies and order workflow. Current policy allows authenticated users to manage product rows; keep admin sign-ups disabled and only create trusted admin accounts.

WHATSAPP
The store contact number is currently set to 03369697899 (international link +923369697899).
