---
name: brain-browse
description: Drives your own logged-in browser (Chrome or Brave) through browser-harness. Use for anything on the live web — researching a person or company's site and socials, reading a page behind a login, mining comment sections for leads, screenshotting a page. Trigger phrases — "look at their site", "check his linkedin", "go find", "pull up", "who's commenting on", "screenshot", "/brain-browse".
---

# /brain-browse — your browser, driven

> A markdown brain can read and write, but not look at the live web. This connects it to **your own browser**, so every login you already have works. Nothing is scraped from the outside and nothing needs credentials. Reading and gathering are free; acting is always your call.
>
> Built on the Second Brain framework by Asadulelah.

Needs [browser-harness](https://github.com/browser-use/browser-harness) and remote debugging enabled once. `plugin/tools/setup.sh` installs the first; `docs/BROWSER.md` covers the second.

## Shape of a call

```bash
browser-harness <<'PY'
new_tab("https://example.com/")
wait_for_load()
print(page_info())
PY
```

- **First navigation is `new_tab(url)`, never `goto_url(url)`** — goto hijacks whatever tab you are actually working in.
- Use the heredoc form for anything multi-line.
- After navigating, `wait_for_load()`.

## How to work

**Screenshot first, then decide.** `capture_screenshot()` is the fastest way to understand a page, find a target, and confirm an action worked. Read the pixel, click the coordinate, screenshot again to verify.

```bash
browser-harness <<'PY'
capture_screenshot()
click_at_xy(640, 412)
capture_screenshot()
PY
```

Coordinate clicks go through iframes, shadow DOM and cross-origin frames without extra work, because hit-testing happens in the browser process.

**Drop to the DOM only when coordinates are the wrong tool** — extracting many rows, reading hidden fields, pulling structured data. Then `js(...)`.

**Bulk static pages:** `http_get(url)` with a thread pool. No browser needed.

**Stale tab:** `ensure_real_tab()`.

## Comment mining

Open a post the people you want to reach follow, scroll the thread, and pull commenter handles with their comment text:

```bash
browser-harness <<'PY'
new_tab("<post url>")
wait_for_load()
print(js("""
[...document.querySelectorAll('article ul li')].slice(0,60).map(n=>n.innerText).join('\\n---\\n')
"""))
PY
```

Selectors differ per site and change; adjust after a screenshot. Then open the promising profiles and note the fit signals. **Keep the comment** — it is the natural opening line of a message and the reason a reply is worth sending. Judging who comments with substance stays with you.

## Rules

- **Never type credentials from a screenshot.** If a page redirects to a login, stop and tell the user.
- **Never send, post, comment, connect, or message** without an explicit go. Reading and gathering are free. Acting is the user's call, every time.
- **This is a real browser and real accounts.** A wrong click has consequences a scraper never would. Screenshot before and after anything that changes state.
- **Rate-limit yourself on social platforms.** Aggressive automated browsing from a real logged-in account risks that account. Slow, human-paced, small batches.

## When it will not connect

The browser needs remote debugging enabled once; the harness error says what to tick. Full detail in `docs/BROWSER.md`. If it still will not connect, fall back to a Playwright MCP, which drives its own browser and can do everything except the logged-in parts.

## See also

- `/brain-leads` — turns what you gather into a verified list.
- `docs/HANDS.md` — the tools overview and setup.
