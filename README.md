# April Ready website

Static one-page site for April Ready (plain-English Making Tax Digital for Income Tax kits).
No build step: `index.html` plus `assets/` is the whole site.

## Rules for this repo

- `index.html` is the source of truth. Edit it directly.
- Never commit paid files here (kits, guides, spreadsheets, the Practice Pack). A site repo can be public, and anything in it can be downloaded without paying. The `.gitignore` blocks common file types, but check before every push.
- Information only, not tax advice. Not affiliated with HMRC or GOV.UK. Do not name or recommend software. Do not claim HMRC approval.
- Facts about the rules come from GOV.UK. Re-check the dates and thresholds before changing them.

## Before the site goes live

Run `bash scripts/prelaunch-check.sh`. It lists the placeholders still in the page
(owner name and address in the footer, draft labels, preview toast, buy buttons not yet
linked to the shop). The site does not go live until it prints `READY`.

## Domain plan

- `aprilready.co.uk` and `www`: this website.
- `shop.aprilready.co.uk`: the Payhip store (CNAME to `domains.payhip.com`).
- Payhip's DNS guidance was checked on 9 December 2026. Re-check it when setting the records.
