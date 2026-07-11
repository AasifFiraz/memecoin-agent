# Scouting History

## 2026-07-10 — $ORBSERV (OrbWallet)

- **Meta**: x402 / AI-agent micropayments ecosystem (Strong confidence — Cloudflare Monetization Gateway Jul 1, x402 Foundation founding members Coinbase/Cloudflare/AWS, Base default settlement)
- **Network**: Solana — CA `HQJwmK24WN3e87aQzNHnUVK4SaNgYfrR3tDkGgWTpump`
- **Meta fit**: Direct — builds the payments-rail itself (agent-native wallet SDK, x402 service discovery, spend policies), not adjacent infra
- **GitHub**: github.com/orbserv-labs/orb-wallet — real, non-fork, MIT license. 24 commits, 2026-05-30 to 2026-07-06. Solo contributor (AI-assisted, co-authored by Claude Sonnet 4.6/Fable 5 per commit messages). Real test suite (covenant.test.mjs — approve/deny/unreachable-daemon/cache-invalidation coverage). No CI/CD config found. Zero issues/PRs (expected at this stage).
- **CODE-AUDIT verdict**: Early but real. Confidence: Emerging.
- **npm package**: `@orbserv-labs/orb-wallet`, matches GitHub + X bio CA exactly. SDK download claim (178/7days, 1,178 total per their 2026-07-09 tweet) independently verified against npm's public download-stats API — confirmed accurate, though daily breakdown shows spikes clustered on release days (npm-stats artifact — CI/mirror re-fetches, not necessarily organic adoption; not evidence of fraud).
- **X account**: @orbserv, created 2026-04-10, verified, 494 followers/157 tweets as of scout date. First observed tweet 2026-06-03 — thematically consistent with current pitch throughout, no rebrand/pivot language found. No tool available to confirm/rule out past handle changes (X doesn't expose rename history via available APIs). ~7-week gap between account creation and first tweet — mildly atypical, flagged not conclusive.
- **Dev-activity flag**: last GitHub push 2026-07-06, ~3.7 days stale as of 2026-07-10 — past the 3-day threshold in exclusion-thresholds.md. Cadence was near-daily before this gap.
- **Exclusion status**: PASS on stage/team-credibility/social-presence/dev-activity(borderline). **Liquidity not verified** — out of scope per TOKEN-SCOUT rules (no DexScreener/CoinGecko queries). Ticker/symbol not confirmed in sourced tweets — CA is the only confirmed identifier.
- **Ranking vs. other x402 candidates scouted same session**: $ORBSERV > $VEYRA > $ATLAS on meta-fit directness. $VEYRA still ahead on visible mcap traction (15K→22K self-reported); $ORBSERV had no mcap figure surfaced anywhere.
- **Context**: scouted after Robinhood Chain meta ($CASHCAT lead — rejected, see session notes: $100M+ MC not early, no official X account found, on-chain analyst flagged wash-trading-pattern signals).

## 2026-07-11 — $HOODETF (HoodETF)

- **Found via**: deep-tech-scout
- **Meta**: Robinhood Chain (RWA/tokenized-equities meta)
- **Score**: not scored — FAILed mandatory verification (no findable GitHub repo/org; X account 2 days old). Product substance indirect leader affiliation only (structurally resembles Index Coop/TokenSets on-chain ETF pattern), no confirmed integration.
- **Status**: invested — small portion size
- **Decision reason**: good project, on-chain ETF basket creator for tokenized stocks
- **Note**: user override — decision made despite FAIL on mandatory verification (no GitHub trail, 2-day-old account). Flagging per exclusion-thresholds.md judgment-call allowance, not auto-approved by scout criteria.
