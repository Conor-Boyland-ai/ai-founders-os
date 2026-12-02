#!/bin/bash
# Fires before every Agent and SendMessage call: the writer gets all of the user's material, unedited, and drafts get checked before the user sees them.
cat <<'JSON'
{"hookSpecificOutput":{"hookEventName":"PreToolUse","additionalContext":"Point the writer to all of the user's material: every page they gave and its sub-pages, plus anything they wrote, unedited, and one line saying what to write. Add no rules, outlines or corrections of your own, because the writer writes best from their material. When a draft comes back, check it against their material before the user sees it, and send it back where it falls short."}}
JSON
