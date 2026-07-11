---
name: calibrate
description: Log a user correction to a past output as a standing rule. Use 
  when the user says something was wrong, off-tone, or should have been 
  scored differently.
model: sonnet
---
# SKILL: CALIBRATE

## GOAL
Capture user corrections to past outputs so behavior improves permanently, 
without requiring the user to re-explain the same preference every session.

## TRIGGER
User indicates a past output was wrong, off-tone, miscalibrated, or should 
have been handled differently — in any skill (scouting, code-audit, content 
drafts, meta calls). Phrases like "that shouldn't have passed," "this doesn't 
sound like me," "you missed something here."

## ACTION
1. Identify precisely what was corrected and which skill/output it relates to.
2. Generalize the correction into a standing rule — not just a note about 
   that one instance. Ask the user to confirm the generalization if it's 
   ambiguous whether it's a one-off or a rule (e.g., "should I exclude all 
   tokens under $50k liquidity going forward, or was this one a specific 
   exception?").
3. Append to /logs/feedback-log.md in this exact format:

   [DATE] Context: [what was being evaluated] | Correction: [what the user 
   said, in their words] | Rule going forward: [the generalized instruction]

4. If the correction directly maps to a threshold that belongs in 
   /profile/exclusion-thresholds.md or /profile/voice-profile.md (e.g., a 
   liquidity number, a banned phrase), update that file directly as well — 
   don't leave a threshold correction sitting only in the feedback log where 
   TOKEN-SCOUT won't automatically check it.
5. Confirm back to the user in one line exactly what was logged and/or 
   updated — do not just say "got it" without showing the actual change.

## IMPORTANT
Do not silently agree and move on without writing to a file. If you 
acknowledge a correction in chat but don't execute the file write, the 
correction is lost the moment this session ends — verbally agreeing is not 
enough.