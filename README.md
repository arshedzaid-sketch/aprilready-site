# April Ready website

Static one-page site for April Ready (plain-English Making Tax Digital for Income Tax kits).
No build step: `index.html` plus `assets/` is the whole site.

## Rules for this repo

- `index.html` is the source of truth. Edit it directly.
- Never commit paid files here (kits, guides, spreadsheets, the Practice Pack). A site repo can be public, and anything in it can be downloaded without paying. The `.gitignore` blocks common file types, but check before every push.
- Information only, not tax advice. Not affiliated with HMRC or GOV.UK. Do not name or recommend software. Do not claim HMRC approval.
- Facts about the rules come from GOV.UK. Re-check the dates and thresholds before changing them.

## Branches

- `main` is the working copy. Nothing here is public by itself.
- `live` is what GitHub Pages publishes. It also holds the `CNAME` file GitHub writes when the custom domain is set, so never delete it.
- Promote with `bash scripts/promote.sh`. It refuses to run until the pre-launch check passes.

## Before the site goes live

Run `bash scripts/prelaunch-check.sh`. It lists the placeholders still in the page
(owner name and address in the footer, draft labels, preview toast, buy buttons not yet
linked to the shop). The site does not go live until it prints `READY`.

## Domain plan

- `aprilready.co.uk` and `www`: this website (GitHub Pages, from the `live` branch).
- `shop.aprilready.co.uk`: the Payhip store (CNAME to `domains.payhip.com`).
- Payhip's DNS guidance was checked on 9 December 2026, and GitHub's on 10 December 2026. Re-check both when setting the records.

## Who runs this

April Ready is a trading name of Zazia Property Management Ltd (Northern Ireland, company number NI691703). Keep the company details in the footer exactly as they appear on Companies House.
