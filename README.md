# My Little Journal

A vintage scrapbook-style personal journal in warm cream, brown, and wine-red tones.

## Current setup

- Frontend: static HTML/CSS/JavaScript in `index.html`.
- Authentication: Supabase Auth (email + password).
- Database: Supabase Postgres.
- Image uploads: private Supabase Storage bucket `journal-images`.
- Data privacy: Row Level Security (RLS) restricts books, entries, tasks, and image files to their owner.
- Supabase project region: Singapore (`ap-southeast-1`).

## Features

- Sign up, sign in, and sign out.
- Multiple journals with custom names, descriptions, and cover colors.
- Journal entries with date, mood, title, body, and an optional image.
- To-do checklist.
- Memory archive with edit and delete.
- Responsive layout for phones and desktops.
- Existing browser-only journal data can be imported after signing in. A backup copy is kept in that browser's local storage.

## Supabase configuration

The frontend uses the project's **publishable key**, which is designed for public clients. Never put a Supabase secret key or `service_role` key in this repository.

The project schema is documented in `schema.sql` and has already been applied to the hosted Supabase project.

Project URL: `https://sgpyslvcwomocfjcwyar.supabase.co`

The Supabase JS client is loaded from jsDelivr with a pinned version.

## First use

1. Open the website.
2. Create an account with an email address and a password of at least 6 characters.
3. If email confirmation is enabled, open the confirmation email before signing in.
4. Your books, entries, tasks, and uploaded images are saved to your account and can be accessed on another device after signing in.

## Important notes

- This repository is separate from BookHub and the Funeral Care application.
- The site must be deployed to a static host (for example, GitHub Pages or Vercel) before it has a public website URL.
- Supabase Free Plan quotas and inactivity pausing policies apply. Check the Supabase dashboard for current usage.
- If you already used the earlier browser-only version, sign in on the same browser and accept the import prompt to transfer local entries and tasks. The old browser copy is retained as a backup.
