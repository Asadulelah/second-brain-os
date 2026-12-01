# Changelog

## 1.2.0 — 2026-12-01: hands

- **`/brain-transcript`**: pull the transcript from a public Fathom share link with no login (`plugin/tools/fathom/grab.py`, Python 3 only), then debrief, file and extract commitments per the vault's auto-ingest rules.
- **`/brain-browse`**: drive your own logged-in Chrome or Brave through browser-harness. Read pages behind your logins, mine comment sections, take screenshots. Reads and gathers; never sends or posts without an explicit go.
- **`/brain-leads`**: scrape with Apify, filter to your ICP, find emails, and verify every address before a list is called send-ready.
- **`plugin/tools/setup.sh`**: checks and installs the tools behind the three skills (`HANDS_NO_INSTALL=1` to check only).
- Docs: new `HANDS.md`, `BROWSER.md`, `APIFY.md`. `manifest.json` gains a `tools` block that `/brain-doctor` now reports on.
- Fix: `marketplace.json` versions now track the plugin version.

## 1.1.0 — 2026-11-04: recall

- **`brain_recall.py`**: every past Claude Code conversation, indexed locally (SQLite FTS5) and searchable in about 0.2 s. Text only, across every `~/.claude*` login, kept after Claude Code deletes old transcripts. Recency-weighted ranking: a year-old match counts half.
- **Digests**: optional Haiku summary, find-me questions and exact atoms (errors and their fixes, commands, decisions) per session, matched by search. Runs on your Claude Code login, never a per-token key.
- **`entity-recall.py`**: names a person or venture you have a page for, and its current state is in context. Keyed off page names and `aliases:`, so no keyword map to maintain. Replaces `context-router-v2.py` in the default wiring (the router still ships, optional).
- `claude-mem` is now optional; nothing core depends on it.

## 1.0.0 — 2026-07-03

First release.
