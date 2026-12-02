---
name: humanizer
description: Strip AI slop from any draft written as the user. Runs a mechanical check script that finds banned words and slop patterns; you fix them and re-run until it passes clean. Use as the final step on every piece before delivering.
---

# Humanizer

The final slop check. Do not deliver any draft until this passes clean.

## The loop (do not skip)

1. Save the draft to a temp file.
2. Run: `python3 .claude/skills/humanizer/check.py <draft-file>`
3. The script prints every violation with its line number.
4. Fix each one in the draft.
5. Run the check again.
6. Repeat until it prints **CLEAN**. Only then is the draft done.

The script is the judge, not your opinion. If it flags something, fix it even if it reads fine to you. Loop until clean.

## What the script catches

Banned words/phrases, every form of "quiet," "most [group]" generalizations, honesty/integrity framing, em dashes, false-suspense transitions, guru setups, ad-style openings, negation reframes ("not X, it's Y" / "the secret isn't A, it's B" / split across two sentences: "That's not X. That's Y."), mirrored-verb pairs ("doesn't feel like fear. It feels like standards.").

## The cleverness pass (after the script says CLEAN)

The script catches words. It can't catch writing that sounds like an author performing instead of the user talking. Read the draft once and ask of every line: **would the user say this out loud to a friend?** If not, say it plain or cut it. Watch for tidy one-liners that end a paragraph, stacked clever lines, and metaphors that impress instead of clarify.

## Never invent facts

No numbers, names, results, events or quotes that aren't in the source material. If the piece needs one you don't have, flag it as `[GAP: ...]`. How you say things is yours to write in the user's voice.

## Adding a banned word

When the user flags a new slop word, add it to the `BANNED_WORDS` list in `check.py`.
