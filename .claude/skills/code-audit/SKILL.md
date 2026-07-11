---
name: code-audit
description: Static-heuristic GitHub repo review to judge genuine engineering 
  vs. vibe-coded or abandoned projects. Use when auditing a repo, checking 
  commit history, or verifying if a project's code is legitimate.
model: sonnet
effort: high
---
# SKILL: CODE-AUDIT

## GOAL
Static-heuristic assessment of whether a project's GitHub repo reflects 
genuine, ongoing engineering effort versus a superficial "vibe-coded" or 
abandoned project. This is NOT a full code review or security audit — it's 
a signal check on legitimacy and activity level.

## SCOPE / LIMITS
State explicitly at the start of output: this is a static-heuristic read, 
not a deep code review or smart-contract security audit. Do not let the 
verdict imply more rigor than was actually applied.

## WHAT TO CHECK (cite specific findings, not impressions)
1. **Commit history**: frequency over time, recency of last commit, whether 
   activity is spread across multiple contributors or concentrated in one 
   person/one burst (a single-person weekend burst followed by silence is a 
   red flag; sustained multi-contributor activity is a positive signal)
2. **Issue/PR activity**: genuine back-and-forth discussion and iteration 
   vs. an empty or cosmetic issue tracker
3. **Code structure signals**: presence of tests, CI/CD configuration, 
   documentation quality and completeness
4. **Red flags**: 
   - Near-identical fork of another project with minimal modification
   - No license file
   - Sudden inactivity shortly after a hype/launch event
   - Commit messages that are generic/non-descriptive across the whole history

## READ FIRST
- /profile/exclusion-thresholds.md — use the defined dev-inactivity window 
  (e.g., "21 days with no commits = treat as dead") as the hard cutoff, 
  don't invent your own
- /logs/feedback-log.md — apply any prior corrections about how strict or 
  lenient this assessment should be

## VERDICT CATEGORIES
Choose exactly one, with the evidence that supports it:
- **Genuine ongoing engineering** — sustained, multi-contributor activity, 
  real iteration
- **Early but real** — limited history but consistent, credible signals of 
  real building rather than performance
- **Likely vibe-coded or abandoned** — matches one or more red flags above, 
  state which specifically

## CONFIDENCE
Since this is static heuristics only, always attach a confidence label to 
the verdict itself (e.g., "Emerging — based on 3 months of commit history, 
no security-level verification performed"). Never present this as a 
definitive legitimacy judgment.

## OUTPUT FORMAT
- Repo name/link
- Verdict (one of the three categories above)
- Specific evidence for each of the 4 check categories (commit history, 
  issue/PR activity, code structure, red flags) — say "not applicable" or 
  "not found" where relevant, don't skip silently
- Confidence label
- One-line recommendation on whether this warrants inclusion in TOKEN-SCOUT 
  scoring or should be deprioritized

## HANDOFF
Findings here feed back into TOKEN-SCOUT's "Team credibility" and "Product 
substance" scoring criteria — if invoked standalone, note that the result 
should be considered alongside TOKEN-SCOUT's other criteria, not as a 
stand-alone investment signal.