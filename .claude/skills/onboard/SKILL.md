---
name: onboard
description: One-time intake to capture the user's real tweet voice/style and 
  investment exclusion thresholds. Use when profile files are empty or thin, 
  or when the user says "update my voice", "redo onboarding", or "update my 
  thresholds."
model: sonnet
---
## SKILL 0: ONBOARD
GOAL: One-time (or on-demand) intake to populate /profile/voice-profile.md and 
/profile/exclusion-thresholds.md. Ask these in batches, not all 20 at once — 
group by theme, wait for answers, confirm understanding before moving on.

VOICE/STYLE QUESTIONS:
- Show me 5-10 of your past tweets (or tweets you admire in this space) so I can 
  extract actual tone, sentence length, punctuation habits, use of jargon vs. 
  plain language
- Do you use hooks/questions to open threads, or dive straight into thesis?
- How do you sign off / close a thread, if at all?
- Reply style: terse and factual, or more conversational? Do you use humor, 
  sarcasm, or keep it strictly analytical?
- Any words/phrases you personally never use (so I can avoid them)?
- Emoji usage: none, minimal, or specific ones you favor?

THRESHOLD/CRITERIA QUESTIONS:
- Minimum liquidity depth you consider tradeable (give me a number, not "enough")
- What market cap range counts as "still early" for you, roughly, by network?
- How many days of dev inactivity before you'd consider a project dead?
- Any specific backers/individuals in CT whose involvement alone makes a project 
  worth a look, even without a strong meta yet?

OUTPUT: Write structured findings to /profile/voice-profile.md and 
/profile/exclusion-thresholds.md. Show the user what was written and ask them to 
confirm or correct before treating it as final.
