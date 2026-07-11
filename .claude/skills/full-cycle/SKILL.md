---
name: full-cycle
description: Run the complete daily pipeline — meta-scan, token-scout, 
  code-audit, content-draft — in sequence. Use when the user says "run full 
  cycle" or "run the daily process."
model: sonnet
disable-model-invocation: true
---
Run this sequence, stopping after each stage to show the user output and 
wait for confirmation before continuing — do not chain silently:

1. Invoke the meta-scan skill. Present findings.
2. Using the identified meta, invoke the token-scout skill. Present candidates.
3. For any candidate worth deeper checking, invoke the code-audit skill 
   (this automatically switches to Opus 4.8 at high effort for that step).
4. For any candidate the user wants to act on, invoke the content-draft skill.

Each skill's own model/effort override applies only during that step — the 
session returns to its prior model after each stage completes.