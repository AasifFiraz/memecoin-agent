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

## 2026-07-11 — $PSCAPE (PumpFunScape) — EXTERNAL CANDIDATE

- **Found via**: Telegram (external source — user-provided)
- **Network**: Solana (Pump.fun token) — CA `9zgqrEUAAz5hrTAaqFdGKVLNjHYLHXmgRoVCw74apump`
- **What it is**: Browser-based MMORPG, RuneScape reimagined with Solana memes as bosses. Play 2 Earn (100K in-game coins = $3 paid in SOL). Live at pumpfunscape.com — 119 locations, breach bosses, meme chests, Deadman Mode. Token utility NOT YET LIVE ("goes live after the official mint" per website).
- **Step 1 — CA-Source Authenticity**: PASS — CA confirmed in official @PumpFunScape bio, matches website pumpfunscape.com. Not a copycat.
- **Step 2 — Activity Gate**: X active (last post today Jul 11, 31 tweets in 6 days). GitHub UNFINDABLE — no public repo. Per strict Activity Gate rule: FAIL (unfindable code activity). Project demonstrates active development via X game updates and live playable game, but no verifiable code trail.
- **Step 3 — Hard Exclusion Criteria**:
  1. MC/attention stage: PASS — ~$17.2K MC (passive, solgames.buzz), very early
  2. Dev/team inactivity: FAIL — no GitHub repo (unfindable), though X comms active
  3. **Liquidity: FAIL** — ~$13.8K (passive, solgames.buzz) < $17K Solana floor. Also not independently verifiable per skill rules (no DexScreener queries). Either clause triggers FAIL.
  4. **Team credibility: FAIL** — fully anonymous dev, no notable backer, no exceptionally strong product/code signal. "Veteran RSPS dev since 2014" is unverified third-party claim (@Osladfundz). Game is a RuneScape private server reskin, not novel tech.
  5. Contract red flags: PASS — mint authority null (renounced), freeze authority null, update authority null. Top holder (30%) is Pump.fun bonding curve (owner: 6EF8rrecthR5Dkzon8Nwu78hRvfCKubJ14M5uBEwF6P = Pump.fun program). Next largest holder 4.1%. No honeypot indicators.
  6. Network: PASS — Solana
  7. Social presence (X): PASS — @PumpFunScape created Jul 5 2026, 127 followers, 31 tweets, verified (paid blue check), last post today. Active, not abandoned.
- **Step 4 — FOMO Cross-Check**: Zero footprint — no thesis posts, no feed activity, no alerts for $PSCAPE from followed traders.
- **Step 5 — Scoring**: NOT PRODUCED — candidate fails multiple hard exclusion criteria (liquidity, team credibility, Activity Gate). Scoring would dress up an unvetted candidate.
- **Step 6 — Follow-on**: N/A — no GitHub repo for CODE-AUDIT, candidate fails exclusion.
- **Confidence label**: Speculative
- **Exclusion status**: **FAIL** — liquidity below $17K floor + anonymous team with no backer/strong code signal + no GitHub trail. Contract safety is clean (all authorities renounced, top holder is bonding curve). Product has a live playable game, but token utility not yet active.

## 2026-07-11 — $HOODETF (HoodETF) — EXTERNAL CANDIDATE (re-evaluation)

- **Found via**: Telegram (external source — user-provided). Previously evaluated via deep-tech-scout same day; user invested as judgment-call override. This is the External Candidate Mode re-evaluation.
- **Network**: Robinhood Chain (Chain ID 4663, EVM) — NOT SOL/BNB/BASE, requires Network Override
- **CA**: `0x51f5aad5aa89a65068834260f898d6079ea81e23`
- **What it is**: On-chain ETF launcher for tokenized stocks on Robinhood Chain. Users create baskets of tokenized stocks (NVDA, TSLA, AAPL, SPY, etc.), set weights/fees, deploy as smart-contract vaults. Backed 1:1 by real tokenized stocks. NAV via Chainlink. Creators earn 90% of fees. Token burn mechanism (19M burned = 1.9% supply). 6 ETFs live, 34 whitelisted stocks. Website: hoodetf.org, app: app.hoodetf.org.
- **Step 1 — CA-Source Authenticity**: PASS — CA in official @Hood_ETF bio, matches website hoodetf.org, block explorer link on website points to same address.
- **Step 2 — Activity Gate**: X active (last post Jul 11 15:08 UTC, 15 tweets in 2 days). GitHub UNFINDABLE — no public repo, no verifiable code trail. Per strict Activity Gate rule: **FAIL** (unfindable code activity).
- **Step 3 — Hard Exclusion Criteria**:
  1. MC/attention stage: ~$370K MC (passive, from fomo feed — MC embedded in trade data). Ran from ~$40K to ~$370K in hours today. Getting attention (BitmanTW call tweet: 14K views). Relative to $PRISM at 6M, still early. **PASS** (borderline — flagging rapid appreciation).
  2. Dev/team inactivity: **FAIL** — no GitHub repo (unfindable). X comms active but Activity Gate requires both.
  3. **Liquidity: FAIL** — Robinhood Chain has no threshold in exclusion-thresholds.md. Cannot verify against any known floor. Per skill rules: "cannot be verified → FAIL." Fomo feed shows active trading with real volume, but no independent liquidity verification possible.
  4. **Team credibility: FAIL** — fully anonymous team. No notable backer. Claims affiliation with @vladtenev (Vlad Tenev, Robinhood CEO) — "@vladtenev had the vision, we executed it" — but NO confirmation from Vlad Tenev or @RobinhoodCrypto. Searched `from:vladtenev HoodETF` and `from:RobinhoodCrypto HoodETF` — zero results from either. This is unverified name-dropping, not confirmed collaboration. Product is live but TVL is only **$141 across 6 vaults** (AUM ranges $1–$40 per vault) — product exists but has negligible adoption.
  5. Contract red flags: **PARTIAL PASS** — standard ERC-20, 590 holders, top holder 8.38% (a contract, likely LP), no single holder >10%. Burn address (0x...dEaD) holds 2.26% — confirms burn mechanism. Blockscout reputation: "ok". No scam flags. BUT contract source code NOT verified (blockscout API returned internal server error) — can't confirm no mint function or upgradeability. Flag as PASS-WITH-CAVEAT.
  6. **Network: NOT SOL/BNB/BASE** — Robinhood Chain (Chain ID 4663). **Network Override**: The product (ETF launcher for tokenized stocks) only works on Robinhood Chain because that's where the tokenized stocks live. This is the chain's native use case — can't exist on SOL/BNB/BASE. Legitimate override.
  7. Social presence (X): **PASS** (barely) — @Hood_ETF created Jul 9 2026 (2 days old), 215 followers, 15 tweets, verified (paid blue check). Active, posting daily. Too new to assess "abandoned after launch spike" pattern — only 2 days of data.
- **Step 4 — FOMO Cross-Check: STRONG FOOTPRINT** (major difference from $PSCAPE):
  - BitmanTW (Bitman): +178% PnL, $3,118 position, multiple thesis posts (main call tweet 14K views)
  - 0xdetweiler (Theo): +157% PnL, $3,579 position, active thesis posts
  - DegenCapitalLLC: +393% PnL, $3,194 position, thesis post
  - Active fomo feed with many buy/sell participants, real exit liquidity observed
  - MC ran from ~$40K → ~$370K+ today (BitmanTW posted "5x thanks for playing")
- **Step 5 — Scoring**: NOT PRODUCED — candidate fails multiple hard exclusion criteria (Activity Gate/GitHub, team credibility, liquidity unverifiable). Scoring would dress up an unvetted candidate.
- **Step 6 — Follow-on**: N/A — no GitHub repo for CODE-AUDIT.
- **Confidence label**: Speculative
- **Exclusion status**: **FAIL** — no GitHub trail + anonymous team with no confirmed backer + liquidity unverifiable on unlisted chain. Contract safety looks reasonable (590 holders, no concentration, burn confirmed, blockscout reputation ok) but source code unverified. Product is live but TVL $141 = negligible adoption. Vlad Tenev affiliation is unconfirmed name-dropping. Strong FOMO footprint from 3 followed traders with significant gains, but price move ($40K → $370K in hours) is narrative/momentum-driven, not fundamentals-driven.
- **Previous evaluation context**: Already evaluated via deep-tech-scout earlier today — same FAIL on mandatory verification (no GitHub, 2-day-old account). User invested as judgment-call override at that time. This External Candidate Mode re-evaluation confirms the same findings with additional data (contract verification, FOMO cross-check, TVL assessment).
- **Note**: user already holds a position — small portion size per earlier entry.
