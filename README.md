# My Little Journal

A responsive vintage-style personal journal starter (cream, warm brown and wine red).

## Current starter
- Bookshelf with custom book names, descriptions and cover colors
- Daily journal entries with date and mood
- To-do list
- Memory archive, edit and delete
- Responsive mobile layout

## Run locally
Open `index.html` in a browser, or deploy the repository as a static site (for example GitHub Pages).

## Important data note
This starter currently saves data in the browser's `localStorage`. It is local to the browser/device and is not yet synced between devices or accounts. Clearing browser data can remove it. Image attachments are currently read locally and limited to 1.2 MB; persistent image storage is not configured yet.

## Optional database schema
`schema.sql` contains a Supabase schema with row-level security policies for books, entries and tasks. It is not connected to this frontend yet. To add accounts and cross-device sync, create a Supabase project, run the SQL, then integrate Supabase Auth/Storage and the client using only the project's publishable/anon key. Never put a service-role key in browser code.
