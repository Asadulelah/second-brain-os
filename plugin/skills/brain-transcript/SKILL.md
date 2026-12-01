---
name: brain-transcript
description: Pulls the full transcript from any public Fathom share link with no login, then debriefs it and files it into the wiki. Use whenever a fathom.video/share link appears, or when asked to pull, transcribe, or write up a call. Trigger phrases — any "fathom.video/share/" URL, "pull this call", "get the transcript", "here's the recording", "write up this meeting", "/brain-transcript".
---

# /brain-transcript — the call, pulled and filed

> Most people record their calls and almost none of it ever gets written down. A call that isn't written down is mostly forgotten within days. This skill closes that gap: pull the transcript, debrief it, file it.
>
> Built on the Second Brain framework by Asadulelah.

**No login needed.** Fathom's own "Copy Transcript" button hits an internal endpoint that a public share link already authorises. The script reads the share page, lifts that endpoint, calls it, and cleans the result.

## Run it

```bash
python3 "${CLAUDE_PLUGIN_ROOT}/tools/fathom/grab.py" "<fathom share url>" /tmp/call.txt
```

Output is a `# Title` line, then `@timestamp - Speaker - text` throughout. Needs Python 3 and nothing else. If `${CLAUDE_PLUGIN_ROOT}` is empty in your shell, use the absolute path to the plugin's `tools/fathom/grab.py`.

**If it errors:** the link is probably private rather than shared, or Fathom changed their markup. Ask for the public share link, or for the transcript pasted directly. Do not guess at the content.

## Then do the actual job

Pulling the transcript is the cheap half. Do not stop there. Follow the auto-ingest rule in the vault's `CLAUDE.md`:

1. **Debrief in chat first** — what happened, the dynamics, who said what, the decision now on the table.
2. **File it** — `journal/YYYY-MM-DD <Title>.md`, distilled, never a raw dump.
3. **Update the people and venture pages** — synthesis rewritten above the line, timeline appended below, back-links added (see `_system/conventions/`).
4. **Pull every commitment** with an owner and a date, in both directions.
5. **Save the raw** to `raw/YYYY-MM-DD <Title> - Fathom Transcript.txt` so the source survives.

## Transcripts lie

Fathom is auto-transcribed and wrong often enough to matter:

- The first line is frequently mangled.
- Speaker attribution flips.
- Names and numbers get invented outright.

Extract the gist and the decisions. Never file a transcript line as a verbatim quote unless it is unambiguous and load-bearing. A garbled word does not become a person, a company, or a price. When a critical section is unclear, ask rather than fill it in.

## See also

- `docs/HANDS.md` — the tools overview and setup.
- `_system/conventions/source-attribution.md` — how to cite the call.
