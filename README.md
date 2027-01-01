# MK Itinerary Maker

A free tool by MK Solutions for travel agents. An agent registers, sets up their profile once (logo, company details, bank details, default policies) and gets an MK Agent ID. Then they enter a trip and download an A4 PDF itinerary (6 pages for a short trip, with pages added on their own for longer trips): cover, trip overview, day-wise plan with photos, quotation with GST, inclusions and exclusions, and policies and terms. There are 8 themes. Current version: 1.2. The release notes agents see live in `RELEASES` in `src/index.html`: add a new entry and bump `APP_VERSION` (and the `v1.x` badge) with each update, and the What's new panel opens once for every agent.

## Files

- `index.html`: the live tool. Upload this to the website, or turn on GitHub Pages for this repo. It is generated, so edit `src/index.html` instead.
- `src/index.html`: the source. With no database keys it runs in preview mode, where accounts stay in the browser.
- `admin.html`: the admin page (generated from `src/admin.html`). It shows how many agencies signed up, how many PDFs they downloaded, and the full agency list with a CSV download. Only accounts listed in the `admins` table can see any data.
- `build.sh`: run `sh build.sh` after editing the source. It writes `index.html` and `admin.html` with the database keys added.
- `supabase/schema.sql`: database tables, row-level security and the Agent ID trigger (Supabase project "NK Itinerary Tool").
- `supabase/feedback.sql`: the `feedback` table that the Feedback button writes to, and the admin page's feedback list. Run it once in the Supabase SQL Editor after `admin.sql`.
- `src/guard.js`: domain lock, put first in both pages by `build.sh`. A copy on another website sends visitors to the real tool and alerts the team.
- `supabase/harden.sql`: database domain lock. Run it once in the Supabase SQL Editor, after the other files.
- `supabase/admin.sql`: PDF download tracking and the admin page's data. Run it once in the Supabase SQL Editor, then run its last line with your own login email to make yourself the admin. To add or remove an admin later, add or delete a row in the `admins` table from the Supabase dashboard.

## Database setup notes

- The live address is https://www.mksolutionsind.com/free-itinerary-maker/app (set as `SITE` in `build.sh`). The MK Solutions website serves this Vercel deployment (https://mkitinerarymaker.vercel.app/) at that path. Confirmation and password reset emails link there. In Supabase, go to Authentication, then URL Configuration, set the Site URL to this address and add it under Redirect URLs.
- The free Supabase email service sends only a few emails per hour. Connect your own SMTP before many agents sign up.
- The key in `build.sh` is the publishable (browser) key. Row-level security makes sure each agent can only see their own profile and trips.
