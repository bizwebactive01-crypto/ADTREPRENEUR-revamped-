# ADTREPRENEUR site

Plain HTML, no build step.

- `index.html`: client-facing page
- `apply.html`: client form (/apply). Saves each submission to your Supabase database.
- `staff/index.html`: staff-only area (/staff): sign in, Responses table, CSV download, SWOT analysis
- `config.js`: your Supabase URL and anon key (the only file you edit)
- `supabase-setup.sql`: creates the tables and the staff-only security rules
- `brand/index.html`: team brand kit (/brand)
- `vercel.json`, `favicon.svg`

## One-time setup (about 20 minutes)

1. Create a free project at supabase.com (pick a region close to Nigeria, e.g. Europe/Frankfurt or London).
2. In Supabase: SQL Editor > New query. Open `supabase-setup.sql`, change the staff emails at the bottom to your team's emails, paste everything and press Run.
3. Authentication > Users > Add user > Create new user. Create one account per staff member using the SAME emails as in step 2. Tick "Auto Confirm User".
4. Authentication > Sign In / Providers: turn OFF "Allow new users to sign up" so nobody can create their own account.
5. Project Settings > API: copy the Project URL and the `anon` `public` key into `config.js`. NEVER copy the `service_role` key anywhere in this site.
6. Upload the folder to GitHub / redeploy on Vercel.
7. Test: submit the form at /apply, then sign in at /staff.

## Adding or removing staff later

Add the email in Supabase (Table Editor > staff) and create the user in Authentication > Users. To remove someone, delete the row from `staff` (and the user).

## Notes

- /staff is not linked from the public pages and is set to noindex. The real protection is the login plus the database rules, not the hidden address.
- Anyone can submit the form, but nobody can read, change or delete submissions without a staff login.
- The optional WhatsApp button on the thank-you page is a convenience. It cannot message the COO automatically (that needs the paid WhatsApp Business API). Check Responses on /staff regularly.
- Clients' answers are personal data. Keep the consent wording on the form, and download CSVs only to staff devices.
