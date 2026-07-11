# Exclusion Thresholds

Status: complete (onboarded 2026-07-08)

## Minimum Liquidity Depth (tradeable floor)
- Solana: $17,000
- Base: $40,000
- BNB Chain: not given — treat as unset, ask before excluding BNB candidates on liquidity alone

## "Still Early" Market Cap Range
- Not a fixed number — relative to a token's realistic upside. Rule of thumb from example given: current MC at ~50% of a reasonably justified target MC counts as early (e.g., $50k MC vs. $100k potential = early)
- When screening, state both current MC and the justified-target MC + reasoning, not just a raw cutoff

## Dev Inactivity → Dead Project
- 3 days of no dev activity (commits, comms, updates) = flag as dead/stale

## Backer/Individual Override (worth a look even without strong meta)
- No fixed allowlist — judged case-by-case on:
  - track record / history on CT
  - trust — do people trust them
  - reputation — do people like them
- Flag backer identity + these three signals whenever surfaced, let user judge rather than auto-filtering
