#!/bin/bash
# Fires before every Agent and SendMessage call: the writer gets the user's material it needs, unedited, and drafts get checked before the user sees them.
cat <<'JSON'
{"hookSpecificOutput":{"hookEventName":"PreToolUse","additionalContext":"Point the writer to only the pages the user gave that its piece draws on (the offer page plus the one or two pages that cover its idea, not every sub-page), plus anything they wrote, unedited, and one line saying what to write. Add no rules, outlines or corrections of your own, because the writer writes best from their material. When a draft comes back, check it against their material before the user sees it, and send it back where it falls short. For a batch, check all the drafts in one pass."}}
JSON
