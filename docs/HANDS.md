# Hands — call transcripts, your own browser, lead lists

> A markdown brain can read, write, reason and remember. On its own it cannot look at the live web, pull a call recording, or build a lead list. These three skills add that. They are optional: the core brain works without them.
>
> Built on the Second Brain framework by Asadulelah.

| Skill | What it does | Needs |
|---|---|---|
| `/brain-transcript <fathom link>` | Pulls the transcript from a public Fathom share link (no login), debriefs it, files it with every commitment, owner and date. | Python 3 |
| `/brain-browse` | Drives your own logged-in Chrome or Brave through [browser-harness](https://github.com/browser-use/browser-harness): read a site or a page behind a login, mine comment sections, take screenshots. | browser-harness, remote debugging enabled once |
| `/brain-leads <niche>` | Scrapes a source with Apify, filters to your ICP, finds emails, verifies every address, hands back a sheet. Refuses to call a list send-ready until every address is verified. | Apify CLI + free account |

Everything runs locally with your own browser and your own accounts. Nothing is shared and nothing phones home. A Playwright MCP is a fine backup browser for screenshots and render checks when the main one will not connect, but it is not bundled.

## Install

The skills arrive with the plugin (see [INSTALL.md](INSTALL.md)). The tools behind them are installed by a script that ships in the plugin:

```bash
bash plugin/tools/setup.sh          # from a clone of this repo
HANDS_NO_INSTALL=1 bash plugin/tools/setup.sh   # check only, install nothing
```

It checks Python, installs `uv` and `browser-harness`, installs the Apify CLI if `npm` is present, and reports what is missing. If you installed through the marketplace, the same script lives inside the plugin directory under `tools/setup.sh`. `/brain-doctor` also reports these.

## Two steps only you can do

### 1. Connect your browser (about 2 minutes)

1. Open Chrome or Brave.
2. Go to `chrome://inspect/#remote-debugging`.
3. Tick **Allow remote debugging for this browser instance**.
4. Click **Allow** on the popup (it sometimes appears behind the window).

Test: `browser-harness <<< 'print(page_info())'`. If it prints the page you have open, you are done. Troubleshooting is in [BROWSER.md](BROWSER.md).

It reads and gathers. It does not send, post, comment, connect or message unless you say go, every time.

### 2. A free Apify account (about 3 minutes)

Sign up at apify.com, then run `apify login` and paste the API token (Settings, Integrations). Actors and rules are in [APIFY.md](APIFY.md).

## Fathom transcripts

Nothing to set up. Drop a `fathom.video/share/...` link:

```
/brain-transcript https://fathom.video/share/xxxxx
```

The grabber is plain Python (`plugin/tools/fathom/grab.py`); it relies on how Fathom's public share page works today and may need updating if Fathom changes it. If it fails, paste the transcript instead.

## Cost

The tools are free. Apify's free plan includes a small monthly credit (about $5 at the time of writing; check current terms). `/brain-leads` filters before anything paid runs, says what a job will cost before spending, and stops rather than assuming.
