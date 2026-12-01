---
name: brain-leads
description: Builds a verified lead list — scrape a source with Apify, filter to your ideal customer profile, find the decision-maker's email, verify every address, and hand back a send-ready sheet. Use for any lead-gen or list-building job. Trigger phrases — "get me leads", "build a list", "scrape", "find businesses in", "who should we contact", "verify these emails", "/brain-leads".
---

# /brain-leads — scrape, filter, verify

> **The rule this skill exists to enforce: no list leaves here unverified.**
>
> Cold email to unverified addresses bounces, and bounces damage the sending domain, which takes weeks to rebuild. Keep the bounce rate under about 2%. This skill will not output a send-ready list until every address has been verified.
>
> Built on the Second Brain framework by Asadulelah.

If the vault has an ICP or target-niche page (for example under `strategy/`) and any outreach notes, read them first. If it has none, ask the user for the ICP in a sentence or two before scraping anything.

## The chain

```
1. SOURCE    scrape, or use a list you already have
2. FILTER    cut to the real ICP before spending anything on enrichment
3. FIND      the decision-maker's email, not info@
4. VERIFY    every address. non-negotiable.
5. SHEET     send-ready, with the personalisation variable already filled
```

**Filter before you enrich.** Enrichment and verification cost credits; the ICP filter is free. Running 500 unfiltered rows through enrichment burns the month's credit on businesses that were never going to buy.

## 1. Source

| What you want | Apify actor |
|---|---|
| Local businesses by area + category | `compass/crawler-google-places` |
| Instagram profiles / followers / commenters | `apify/instagram-scraper` |
| Instagram profile detail | `apify/instagram-profile-scraper` |
| Facebook pages | `apify/facebook-pages-scraper` |
| Google search results | `apify/google-search-scraper` |

```bash
apify call compass/crawler-google-places --input '{
  "searchStringsArray": ["property management Dallas"],
  "maxCrawledPlacesPerSearch": 100,
  "language": "en"
}' --output-dataset > /tmp/raw.json
```

Actor names and input schemas are third-party and change; check the actor's page if a call fails. **For comment-mining, use `/brain-browse`** — that method depends on judging who engages with substance.

## 2. Filter to the ICP

Apply the user's own criteria: company size, whether the owner is reachable, visible operational pain, ability to afford the offer. Cut hard. A 500-row list filtered to 60 real fits is a better input than 500 rows.

## 3. Find the email

Prefer the decision-maker over `info@` / `contact@`; a generic inbox is a gatekeeper. Pattern-derive from the domain (`first@`, `first.last@`, `firstlast@`), then **verify** — derived patterns are exactly what bounces. Never send to a derived address that has not been checked.

## 4. Verify — the gate

```bash
apify call account56/email-verifier --input '{
  "emails": ["a@example.com","b@example.org"]
}' --output-dataset > /tmp/verified.json
```

Keep only `valid`. **Drop `risky` and `unknown` as well as `invalid`.**

```
[ ] every address verified
[ ] risky + unknown dropped, not "sent anyway"
[ ] bounce projection under 2%
[ ] sending from a dedicated outreach domain, not the main one
[ ] domain warmed
[ ] SPF / DKIM / DMARC configured
```

If any box is unchecked, say so and stop. A blocked batch costs a day; a burned domain costs a month.

## 5. The sheet

```
LIST — <niche>                                    <date>
Sourced <N> → ICP filter <N> → found <N> → VERIFIED <N>
Projected bounce: <N>%

| Company | Person | Role | Email | Signal | Variable |
```

**Signal** = the specific thing that makes them a fit. **Variable** = the personalisation token the message inserts; it must be real and specific, not "your industry".

File the sheet and the run summary into the vault (a `knowledge/` or venture page), per the filing rules.

## Money

Free tier only unless told otherwise (Apify's free plan is about $5 of credit a month; check current terms). Before any run that will consume meaningful credit, say what it will cost and wait for a go. Never burn credits on a speculative scrape. Use the user's own Apify account, never anyone else's token.

## See also

- `docs/APIFY.md` — account setup and the actors.
- `/brain-browse` — hand-driven lead research.
