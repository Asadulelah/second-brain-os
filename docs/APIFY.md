# Apify — scraping and email verification

Used by `/brain-leads`. Overview in [HANDS.md](HANDS.md).

## Setup

1. Free account at apify.com.
2. `apify login` (needs the Apify CLI: `npm install -g apify-cli`).
3. The token is under Settings, Integrations, API token.

The free plan includes a small monthly credit (about $5 at the time of writing). It stretches far because the ICP filter runs before anything paid.

## The actors

| Job | Actor |
|---|---|
| Verify emails | `account56/email-verifier` |
| Local businesses | `compass/crawler-google-places` |
| Instagram profiles / commenters | `apify/instagram-scraper` |
| Instagram profile detail | `apify/instagram-profile-scraper` |
| Facebook pages | `apify/facebook-pages-scraper` |
| Google search | `apify/google-search-scraper` |

Actors are third-party and can change or disappear; check the actor's page if a run fails.

## The rule

**Every address gets verified before any batch goes out.** Keep only `valid`. Drop `risky` and `unknown` as well as `invalid`: a risky address is how you get a bounce, and bounces damage your sending domain. Aim for a bounce rate under 2%.

## Money

`/brain-leads` says what a run will cost before spending, and stops rather than assuming. Filter the list to your real ICP first; enrichment on rows that were never going to buy is how a month's credit disappears. Use your own account and never anyone else's token.
