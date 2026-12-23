# CookPrep upload and deployment guide

## Files to upload

Upload the contents of this folder to a new GitHub repository:

`/Users/akashbodiwala/Documents/Codex/2026-12-18/do/work/guide101`

The easiest option is to upload the prepared archive supplied with this project. It excludes `node_modules`, build output, local runtime state, passwords, and backup files.

## GitHub

1. Sign in to github.com.
2. Choose **New repository**.
3. Name it `cookprep-guide` and keep it private.
4. Open the repository and choose **Add file → Upload files**.
5. Upload the contents of the prepared archive. Do not upload the archive as one nested file.
6. Commit the files to the `main` branch.

## Vercel

1. Sign in to vercel.com.
2. Choose **Add New → Project**.
3. Import the `cookprep-guide` GitHub repository.
4. Select the project root and keep the detected framework settings initially.
5. Do not deploy publicly yet.

## Important database requirement

This project currently uses Cloudflare D1 through the OpenAI Sites deployment. A GitHub upload alone does not move the student database, payment records, progress, or owner accounts to Vercel. Before using Vercel as the production site, the database layer must be migrated to a Vercel-compatible database such as Neon Postgres or Supabase and the database adapter must be updated.

Do not copy the live owner password or the existing D1 credentials into GitHub.

## Environment variables

In Vercel, open **Project → Settings → Environment Variables**. Add variables only after the Vercel database has been created and the application adapter has been migrated.

Required application settings will be:

`ADMIN_USERNAME` — `akash.owner`

`ADMIN_PASSWORD_VERIFIER` — a generated PBKDF2 verifier, not the readable owner password. Never invent this value or commit it to GitHub. Generate it during the production setup and store it in Vercel as a **Sensitive** value.

`DATABASE_URL` — the private connection string supplied by the chosen production database provider. Never commit it to GitHub.

Any additional database or session secret variables shown by the selected provider must also be added as Sensitive values. Do not add payment secrets until a payment provider is actually connected; the current Interac workflow is manual.

## Interac manual payment

The owner dashboard records a student’s payment reference and grants 90-day access after you verify the deposit. Put your Interac email, payment instructions, and QR/barcode image in the site content or environment settings only after confirming which Interac account should be public.

## Future changes

After the first deployment, edit the local files, then use GitHub Desktop or these commands:

```text
git add .
git commit -m "Describe the change"
git push origin main
```

Vercel redeploys the new commit automatically. Database migrations must be run separately and backed up before deployment.

## Launch checklist

Test owner login, student registration, manual payment approval, 90-day expiry, package revocation, reports, password changes, one-device sessions, mobile layout, and database backups before changing the domain to Vercel.
