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

## 2026-07-12 — $Yarrow (auto-scouted via fomo alerts poll — FAILED exclusion criteria (soft/inconclusive), needs your own DD)

## Yarrow ($YARROW) — External Candidate DD

**Network correction:** not Base. Robinhood Chain — separate L2 (Arbitrum-tech, chain ID 4663, RWA-focused), confirmed real via Vlad Tenev's own tweet ("building robinhood chain to be best chain for RWA"). fomo's networkId=4663 tag is this chain, not Base.

**1. CA-source authenticity — PASS.** Official @YarrowTrade tweet (2026-07-10, ca: line) posts exact same address `0x5d6fa71583e40d6a40ab09cd071f24f6603b0970`. Not a copycat/third-party riff — trader's alert traces to project's own account.

**2. Activity gate — PASS.** X account created 2026-07-10 (2 days old), 38 posts, latest hours before this check, dense technical content (not price talk). No dedicated Yarrow GitHub repo found — but their credited dependency (Percolator engine, github.com/aeyakovenko/percolator-cli) has active commits, formally-verified (Kani proofs), mainnet Solana deploys, most recent push days ago. Yarrow explicitly discloses it as third-party, not their own repo.

**3-9. Hard exclusion (7):**
| # | Criterion | Result |
|---|---|---|
| 1 | MC/stage | Not evaluated — no price tool per rules |
| 2 | Dev/team inactivity | PASS — active same-day X comms |
| 3 | Liquidity | **FAIL — unverifiable.** Brand-new chain, no DEX/aggregator data reachable, price tools out of scope |
| 4 | Team credibility | PASS (exception) — anon team, but exceptionally strong product signal (see below) overrides anon-only fail |
| 5 | Contract red flags | **Unverified, not confirmed.** Blockscout holder data returned internally inconsistent numbers (couldn't cleanly compute concentration %); mint/renounce status not found. No honeypot proof either way |
| 6 | Network | Not SOL/BNB/BASE → needs override. Override thesis: first serious perps build on a brand-new, credibly Robinhood-linked L2 at its actual launch week — real but immature-infra risk |
| 7 | Social (X) | PASS on letter (found, active, not abandoned) — flag: only 2 days old |

**10. Fomo cross-check:** Independent theses from 6+ traders you follow (BitmanTW, 0xx_Hammy ×2, opportunist, xiaopaofu, bigslime ×2, vascodicaprio), several already up 17-144% pnl, calling it "first perp tech on Robinhood," "only perp tech play." Real corroboration beyond the single @hihi33 alert.

**Product substance (why this isn't meme-only):** live technical threads — exact funding-rate math verified to 7.8ppm against contract output, closed-form liquidation price derivation, dual-oracle cross-price for tokenized equities (TSLA/ETH via Chainlink), stated "no fabricated numbers ever" policy, deliberately small vault caps pending audit, explicit non-affiliation disclaimer re: Robinhood Markets Inc. (avoids the $RVI-style copycat trap). Anon team, but this is not a thin wrapper.

**Scoring (informational, given soft-FAIL — not a clean pass):**
| Meta Fit | Team Activity (code) | Social (X) | Product Substance | Stage | Network Fit | Leader Affiliation | Overall |
|---|---|---|---|---|---|---|---|
| 5 | 2 | 3 | 5 | 5 | 2 | 4 | **~3.7/5** |

Leader affiliation = indirect-but-honest: real technical dependency on Yakovenko's formally-verified engine, disclosed as third-party not a claimed partnership.

**Verdict — FAIL, severity: soft.** Fails purely on data-gap grounds (liquidity unverifiable, contract concentration data unreliable, non-SOL/BNB/BASE network) — not on any confirmed-bad signal. No honeypot proof, no copycat pattern (CA-authenticity passed), no meme-only markers. Matches your $AssetH/$HOODETF pattern: anon team + real product signal + young account + unconfirmable chain data. Worth your own manual liquidity/contract check before sizing in.


## 2026-07-12 — $FLOW (auto-scouted via fomo alerts poll — FAILED exclusion criteria (soft/inconclusive), needs your own DD)

## FLOW ($RobinFlow) — EXTERNAL CANDIDATE MODE result

**CA-source authenticity: PASS.** CA `0xe59eccb15ea07a755eb9587eefda7929559e1fa6` traced direct to @RobinFlow_App's own original launch tweet, not third-party/reply. Verified account, matches CA in @BitmanTW's alert exact.

**Robinhood Chain itself: legit, not copycat.** Confirmed via Vlad Tenev's (Robinhood CEO, verified) own tweet: "we're building robinhood chain... best chain for RWA." ChainID 4663 already indexed by MetaMask, Uniswap, DefiLlama, TrustWallet, L2Beat, ethereum-lists 4 days post-launch. Real infra, not trademark-riding scam pattern (unlike $RVI/Robinhood-fund case in feedback log). Network field corrected: this is Robinhood Chain (own L2, secured by Ethereum, bridges from Base) — not Base itself.

**What RobinFlow is:** on-chain token distribution protocol — vesting, streaming payroll, locks, staking, airdrops. Contracts verified onchain, reentrancy-guarded, checks-effects-interactions pattern, flat-fee model (0.025 ETH cap, no % cuts). Compared by independent trader (@hypermaddd) to Streamflow — real analogous Solana protocol, not vague narrative similarity.

**Activity gate:** X — created Jul 8 2026 (4 days old), 81 tweets, daily posting, real organic replies. No GitHub repo found under obvious org names (contracts verified onchain instead — common for DeFi infra teams). No stale-3-day-window trip.

**Hard exclusion criteria:**
1. Market cap: ~$248k mcap, $268k 24h vol (blockscout token endpoint — flagging this pulled from block-explorer data that may route through CoinGecko pricing; not DexScreener/CoinGecko queried directly, but caveat as semi-price-API-adjacent; timestamp: now, self-verify before acting).
2. Dev inactivity: PASS — active daily.
3. Liquidity: **unverifiable** — no DEX pool-depth data available (script barred from actively querying price/liquidity APIs; blockscout doesn't expose LP depth). FAIL on strict reading, but data-gap not confirmed-thin.
4. Team credibility: anon team, no named backer — but real shipped product + real third-party usage ($RANGER, $HOODMARKET, $RPP402 locked via RobinFlow per project's own tweet, unverified 3rd-party self-reports). Borderline FAIL.
5. Contract red flags: verified source onchain, 1150 holders, top holder ~9.87% (several "large holders" are smart-contract wallets — likely pools/vesting escrow, not one whale). No honeypot/concentration red flag found. Full mint-authority function audit not done — partial verification only.
6. Network: not SOL/BNB/BASE → Network Override required. Override thesis: real Robinhood-backed L2, fast real ecosystem indexing, RobinFlow = foundational day-one infra.
7. Social presence: verified, active, legit engagement — but only 4 days old = "too new to fully assess," not abandoned.

**Fomo cross-check:** multiple independent traders (@hypermaddd, @BitmanTW) hold real theses, real position ($BitmanTW: +112% PnL, $1133 position) — not pure PnL/hype talk, references actual product function.

**Verdict: FAIL — soft.** Trips liquidity-unverifiable + anon-team + new-account, but zero confirmed-bad markers (no honeypot, no copycat, real functioning product, real Robinhood-Chain legitimacy, real third-party usage). Matches exactly user's $AssetH/$HOODETF pattern from feedback log — data-gap FAIL, not confirmed-bad FAIL.

| Token | Network | Meta Fit | Team Activity (code) | Social (X) | Product Substance | Stage | Leader Affiliation | Overall | Exclusion |
|---|---|---|---|---|---|---|---|---|---|
| FLOW | Robinhood Chain (4663) | 5 — direct, IS the infra meta | 2 — no GitHub, but verified onchain contracts | 3 — active/legit, only 4d old | 4 — real, specific, audited-pattern code | 5 — very early, chain 4d old | 3 — chain itself legit, no direct Robinhood-corp/RobinFlow tie confirmed | 3.6 | FAIL (soft) |

Confidence: Emerging.


## 2026-07-12 — $AssetH (auto-scouted via fomo alerts poll — FAILED exclusion criteria (soft/inconclusive), needs your own DD)

**Backfilled entry (2026-07-12).** Evaluated 2026-07-12T10:49:12Z, before the soft/hard FAIL severity feature existed — never surfaced to scouting-history.md/Telegram at the time as a result. Reclassified as **soft** on review and surfaced now per user request, since the original finding reads as the same pattern as $AssetH's and $HOODETF's real investment outcomes (anon team + unverified specifics, not a proven scam) rather than confirmed-bad.

- **Network**: Base
- **Token address**: `0x9077841e155faaf4e4e89470822c2187eeef7777`
- **What it is**: AssetHood — claims to be an RWA tokenization launchpad on Base.
- **Exclusion status**: FAIL — liquidity unverifiable (the CA cited everywhere resolves to a 0-supply/0-holder ERC-1155 vault/receipt contract, not the actual tradeable token market) AND team credibility fail (fully anonymous team, no verifiable notable backer, no GitHub/audit signal).
- **Social presence**: active, verified X account, 3 days old at time of evaluation.
- **Confidence**: Strong (in the FAIL finding itself, not in the project).
- **Note**: this is the original finding text, not a fresh re-run — liquidity/contract status may have changed since 2026-07-12T10:49:12Z. Worth a fresh manual check if pursuing.

## 2026-07-12 — $NAVEN (manual deep-history scan — PASS)

**Backfilled entry (2026-07-12).** Found via manual DEEP-HISTORY MODE token-scout run (X search, not fomo alerts), evaluated same session but never routed through the automated pipeline's delivery path — surfaced now per user request.

- **Network**: Robinhood Chain (chainId 4663)
- **Token address**: `0xeafa804083a4886a9460b5b19557334a652beba8`
- **What it is**: NAVEN — first x402 machine-to-machine payment facilitator on Robinhood Chain. Native $USDG support, "Workspace already live" for deploying production AI agents.
- **Exclusion status**: PASS. Real, active official account (@NavenNetwork) posting CA confirmations and feature updates. No GitHub found, but real public comms substitute per current criteria. Contract not block-explorer-verified this session — flagged as unverified, not assumed clean.
- **Social presence**: verified handle, active, posted today.
- **Confidence**: Emerging. Score: 3.6.

## 2026-07-12 — $VENA (manual deep-history scan — PASS, low confidence)

**Backfilled entry (2026-07-12).** Same sourcing/routing gap as $NAVEN above.

- **Network**: Robinhood Chain (chainId 4663)
- **Token address**: `0xfbd1bf9d354cd8197ab54f80778c03cc468adaaf`
- **What it is**: Two independent fomo-alert theses call VENA "first mining protocol/infra on Robinhood" — but the verified official account's actual content (VenaLand, Orbital Chest, VPICK NFT minting) is gamified NFT/collectible, not mining infra.
- **Exclusion status**: PASS on the 6 criteria technically, but thesis and observed product genuinely do not match — treat with real skepticism, not a clean recommendation.
- **Confidence**: Speculative. Score: 2.0.

## 2026-07-12 — $Robinliquid (manual deep-history scan — FAILED exclusion criteria (soft/inconclusive), needs your own DD)

**Backfilled entry (2026-07-12).** Same sourcing/routing gap as above.

- **Network**: Robinhood Chain (chainId 4663)
- **Token address**: `0x1cd3e1523bc8ac03aa95f8f84cb95b051b3a27ac`
- **What it is**: Token launchpad on Robinhood Chain claiming a self-deepening liquidity mechanism (auto-claims trading fees every 5min, swaps half back into locked LP).
- **Exclusion status**: FAIL — soft. Social presence (Criterion 6): no original post found from either @RobinLiquid or @RobinLiquidApp despite real community chatter and a ~$100k mcap; surrounding replies read like bot-farmed engagement; one real unresolved technical question surfaced about whether the tech actually works.
- **Confidence**: Speculative. Score: 1.8.

## 2026-07-12 — $RAXOL (manual deep-history scan — FAILED exclusion criteria (soft/inconclusive), needs your own DD)

**Backfilled entry (2026-07-12).** Same sourcing/routing gap as above.

- **Network**: Robinhood Chain (chainId 4663)
- **Token address**: `0xf44702b17d9abD53815F703e772F35E9c71A53af`
- **What it is**: Open-source runtime for financial AI agents (isolated process + wallet per agent, human-signed spending mandate), launched via Virtuals on Robinhood Chain.
- **Exclusion status**: FAIL — soft. Team credibility (Criterion 3): flagship claim is "2,300+ GitHub commits" plus an extraordinary team pedigree (Lido, Blockdaemon, DOJ Financial Intelligence, FBI-DOJ AML, US Army Intelligence). Checked directly: the project's own confirmed GitHub org (axol-io, real, 26 public repos of Ethereum infra tooling) has zero repos matching Raxol or a financial-agent-runtime product. Not proven malicious — an unsubstantiated marketing claim, not a fabricated shell.
- **Confidence**: Speculative. Score: 2.2.

## 2026-07-12 — $HOODETF (auto-scouted via fomo alerts poll — FAILED exclusion criteria (soft/inconclusive), needs your own DD)

## HOODETF — External Candidate DD

**Network correction:** not Base perps. Verified via web search: Robinhood Chain is its own permissionless Ethereum L2 (Arbitrum Orbit, settles to Ethereum, Blockscout-powered explorer at robinhoodchain.blockscout.com). Not SOL/BNB/BASE — falls under Network Override, addressed below.

### Activity Gate (X)
Official account `@Hood_ETF`: created Jul 9 2026, 379 followers, 26 tweets. Most recent post today (Jul 12, 11:50 UTC) — inside the 3-day window. **PASS.**

### Hard Exclusion Criteria (6)

1. **Market cap/stage (passive-only)** — Two passive trader-tweet mentions: "$HOODETF sitting at 110k" (Jul 11) and "buying 2% at 140k MC" (Jul 12). Self-reported, dated, not independently verified. Very early stage relative to the meta's own bellwether ($PRISM, cited by traders as having run to $6M). **PASS** (early).
2. **Dev/team activity** — Team posted 3 substantive product-update threads in <30h, including a live borrow/lend feature launch today that directly confirms the source thesis ("borrow against ETF baskets... soon" → shipped same day). **PASS**, clearly active.
3. **Team credibility** — Anonymous team, no named individuals, no notable backer. But real product signal is strong: live app at app.hoodetf.org with 6 functioning ETF baskets backed by real tokenized stocks (NVDA/TSLA/GOOGL/AAPL/AMD/MU/QQQ/SPY), on-chain NAV, oracle-fallback redemption design, docs.hoodetf.org, and a considered public response to contract-malicious rumors. **PASS** (anon + exceptionally strong product signal exception).
4. **Contract red flags — real block-explorer check performed:**
   - Contract **unverified** on Blockscout (source not published).
   - Bytecode scan: no explicit mint/owner function detected (not 100% certain without verified source).
   - 560 holders. Top holder ~10.9% (likely a protocol vault, not confirmed), burn address ~3.4%, next 8 holders 1.4–2.1% each — not extreme concentration.
   - Team publicly addressed "malicious contract" rumors: token was deployed via Noxa.fi launchpad, not a custom team contract, removing team-side mint/control risk — a claim, not independently verified.
   - **FAIL — unverifiable, not confirmed-bad.** No proven red flag surfaced, but source code isn't public so a clean bill can't be issued. This matches this exact token's own prior-session finding ("$HOODETF's unverified source") already logged as a soft case.
5. **Network** — Not SOL/BNB/BASE. **Override accepted**: first-mover ETF-basket-launcher protocol native to Robinhood's own brand-new L2, explicitly named by traders as "the core narrative of Robinhood chain."
6. **Social presence (X)** — No abandonment, no >3-day gap, active engagement including addressing FUD. **PASS** on the letter of the criterion — flagging separately that the account itself is only 3 days old, which caps confidence even though it doesn't trigger this specific FAIL condition.

**Exclusion Status: FAIL — severity: soft** (only failing criterion is an unverifiable contract, not a proven scam marker; everything else — team activity, product substance, social presence — is real and positive).

### Fomo Cross-Check
`opencli fomo thesis` on this CA returned 13 independent trader comments (Kusco, BitmanTW, 0xdetweiler, hihi33), all positive-PnL positions, referencing the same borrow/lend launch and comparing it to $PRISM. Independent corroboration beyond the single source alert.

### Scoring (7 criteria, 1–5)

| Token | Network | Meta Fit | Team Activity (code) | Social Presence (X) | Product Substance | Stage | Leader Affiliation | Overall | Exclusion Status | Thesis |
|---|---|---|---|---|---|---|---|---|---|---|
| $HOODETF | Robinhood Chain (override) | 5 — direct: named "core narrative" of a brand-new chain by multiple traders | 3 — no public GitHub found (normal per policy), but shipped feature-complete app w/ sophisticated vault/NAV/redemption design | 4 — active, FUD-addressed, but only 3 days old | 5 — live basket creation, real stock-backed vaults, in-kind oracle-free redemption, borrow/lend just shipped | 5 — ~$110–140k self/trader-reported MC, 3 days old, first-mover on a chain itself only just live | 3 — built on Robinhood's real permissionless L2 and RobinhoodCrypto-branded messaging, but no confirmed official partnership; comparison to $PRISM is narrative, not structural | **4.1/5** | FAIL (soft) | On-chain ETF-basket launcher + basket-collateralized lending, native to the brand-new Robinhood Chain; real live product with vault backing, unverified contract source is the only open gap |

Confidence: **Emerging** (real product, real independent trader corroboration, active team — capped below Strong by unverified contract source and a 3-day-old X account).


## 2026-07-12 — $COMPUTE (auto-scouted via fomo alerts poll)

## COMPUTE — DD Result

**Correction on network:** fomo tagged this "Base perps / networkId=4663" but real evidence (project's own bio, tweets, Blockscout match) confirms **Robinhood Chain** — Robinhood's own Arbitrum L2 (real, launched 2026, docs at docs.robinhood.com/chain), not Base. Contract 0xEf52...97777 matches exactly on `robinhoodchain.blockscout.com`.

**Activity gate (X):** @ComputeHood, created Jul 9 2026 (3d old), verified, 915 followers, 109 tweets, posting multiple times/day, most recent hours old. PASS — no staleness.

**Hard exclusion (6):**
1. MC/stage (passive-only): project's own tweet states $828K 24h vol, $49K liq — early, not established. N/A→PASS.
2. Dev/team activity: extremely active. Shipped Portfolio X-Ray, Rug Radar, terminal UI resize/zoom — all same day, responding live to user feedback in-thread. PASS, strong.
3. Team credibility: anon (no doxx found), but product signal exceptionally strong (live working tools) → does not FAIL per criterion wording.
4. Contract red flags: **real check done**. Verified on Blockscout. EIP-1167 clone of implementation `0x7777C87...` — matches Rooket/7777, a known Robinhood Chain bonding-curve launchpad template, not a bespoke contract. 969 holders, top holder = Uniswap LP (8.1%, normal), largest actual wallet ~5% (smart-account proxy), rest <2% each — no extreme concentration. Could not query explicit `owner()`/mint-renounce state directly (API 404/500 on that call) — flagging this gap explicitly, not assuming clean. No honeypot/scam indicator found in what was checked.
5. Network: not SOL/BNB/BASE → needs override. Override thesis: Robinhood Chain is a real, newly-launched, brand-backed institutional L2 (not a copycat/fork narrative) — legitimate reason to look past default network preference.
6. Social (X): active, verified, real engagement (25-77 likes/post), not abandoned. PASS.

No copycat pattern — ComputeHood builds tooling *for* Robinhood Chain traders, doesn't claim to *be* Robinhood. Distinct from the $RVI-style impersonation pattern flagged before.

**Fomo cross-check:** multiple followed traders independently active — BitmanTW (source, +93% PnL live), exploit (+1.45%, called it "most confident utility/AI play on Robinhood"), bruhcolli ("rotation to utility will be generational"), youwish, iamthanh — all discussing product substance (X-spaces, terminal, chat), not pure PnL talk.

**Scoring (7):**
1. Meta relevance: 5 — direct infra play for the Robinhood Chain meta itself
2. Team activity (code): 3 — no GitHub found (not a fail per rules), but shipping cadence visible via live product
3. Social presence (X): 4 — active, verified, organic engagement, only docked for 3-day account age
4. Product substance: 5 — live pay-per-query terminal, Portfolio X-Ray, Rug Radar, real screenshots/demos
5. Stage: 5 — very early, 3-day-old project on a chain that itself just launched
6. Network fit: 3 — override applied, not default SOL/BNB/BASE
7. Leader affiliation: 4 — built natively on an actual Robinhood-operated chain (verified via robinhood.com/us/en/chain), not narrative-only

Overall ≈ **4.1/5**. Confidence: **Emerging** (real, live, verified product + trader corroboration, but very short track record and unconfirmed mint-renounce status keep it short of "Strong").


## 2026-07-12 — $BioLLM (auto-scouted via fomo alerts poll)

Network correction confirmed on-chain: this is a **Solana** token (not Base/Robinhood perps) — team's own tweet states `solana:9oxGicd5KXNcthYM6yD23X9zcznQVnHjrAEN38fFpump`, and RPC data confirms same mint on Solana. fomo.family's "robinhood/networkId=4663" label wrong for this candidate.

## BioLLM — EXTERNAL CANDIDATE MODE

**Activity Gate (X-only):** @BioLLM_ (verified, created Mar 2026, 2699 followers) posted today 16:55 UTC. Within 3-day window. PASS.

**Hard Exclusion (6 criteria, current calibration):**
1. MC/stage (passive-only): no $ figure seen in data actually read today. One stale third-party claim exists ("$355k→$2.1M", tweet by @Cypherpunkgod1, 2026-07-02) — reported as attributed historical claim only, not current, not verified. N/A, not FAIL.
2. Dev/team activity: PASS. Team member @4R7I5T ("Garrett," named on MCGlive podcast) has active GitHub — `neuroperp` pushed 2026-07-05 (7 days ago), other CL1 repos touched this month. Token-specific repo `BioLLM_Solana_dApp` stale since 2026-04-30, but dev active elsewhere + BioLLM_ X posting product updates every 1-3 days. No "zero activity anywhere" condition met.
3. Team credibility: PASS. Not anon — @4R7I5T has multi-month public GitHub history of real Cortical Labs CL1 work predating token, appeared named on podcast.
4. Contract red flags (real block-explorer check via Solana RPC): mint authority = null, freeze authority = null (renounced, confirmed). Top holder ~10% (account type ambiguous — self-referential owner field, couldn't fully classify, flagging honestly rather than assuming). 2nd holder (~5.4%) confirmed = PumpSwap AMM pool, not a whale. No honeypot/extreme-concentration pattern found. PASS.
5. Network: Solana confirmed — in-scope, no override needed.
6. Social presence (X): PASS. Verified, active, engagement proportionate to followers, named team member public-facing.

No hard-exclusion FAIL. **Exclusion status: PASS.**

**Fomo cross-check:** `opencli fomo thesis` for this CA → no thesis data on fomo.family beyond the alert already given (EMPTY_RESULT). No corroborating/contradicting fomo trader activity found independently.

**Scoring:**

| Criterion | Score | Basis |
|---|---|---|
| Meta relevance | 4/5 | Bio-computing/wetware-AI niche, genuinely technical, not just narrative |
| Team activity (code) | 3/5 | Dev active, but token-specific repo stale 2+ mo, affiliation to on-chain CA not cryptographically confirmed |
| Social presence (X) | 4/5 | Verified, consistent cadence, real engagement |
| Product substance | 4/5 | Real dependency on Cortical Labs CL1 (verified real biotech co, actual biological computer), live product (BioLLM Studio), tutorials |
| Stage | 3/5 | Not brand-new — 3rd-party traders referenced a prior price run 10 days ago |
| Network fit | 5/5 | Solana, full marks |
| Leader affiliation | 4/5 | Direct technical dependency on Cortical Labs (real, checkable); IBM "Silver Business Partner" claim only partially independently confirmable |

**Overall: ~3.9/5. Confidence: Emerging** — real, checkable technical substance (Cortical Labs dependency, clean contract, identifiable active dev) but gaps remain unconfirmed (IBM tier, exact repo↔CA link, one holder's account type).

**Thesis:** Bio-AI token training on live Cortical Labs CL1 neuron data, run by an identifiable, technically active developer (@4R7I5T) with real GitHub history in the space and a verified, consistently active X presence — clean contract (mint/freeze renounced) — main open question is confirming the IBM partnership tier and whether the token's on-chain identity is directly tied to the same team producing the GitHub work.


## 2026-07-12 — $RPP402 (auto-scouted via fomo alerts poll — FAILED exclusion criteria (soft/inconclusive), needs your own DD)

## RPP402 — External Candidate DD

**Network correction:** confirmed via robinscan.io + web search — this is **Robinhood Chain** (chainId 4663), Robinhood's own Arbitrum-tech L2, mainnet launched 2026-07-01 for tokenized stocks/perps. Permissionless, Ethereum-compatible — anyone can deploy. NOT Base. Candidate's "Base perps" label wrong; networkId 4663 tag right.

**Activity gate (X):** @rpp402 created 2026-07-10, 44 tweets, verified badge (paid, not org-verified). Fomo theses cite rpp402 posts as recent as today (2076305812683690182, tied to 2026-07-12T14:17 alert). Within 3-day window. **PASS.**

**Hard exclusion (6):**

1. **MC/stage** — no passive figure in any data pulled. **N/A.**
2. **Dev/team activity** — real: 7 RFC specs (RPP402-000→006), live npm packages (@rpp402/sdk, /cli, /protocol, /registry), working playground/registry/examples on rpp402.com. **PASS.**
3. **Team credibility** — anon, no named backer, but product/code signal strong enough to clear bar (real spec + shipped SDK, not vaporware). **PASS.**
4. **Contract red flags** — direct check via robinscan.io (real explorer for this chain, not basescan — first basescan pull was a dead end, wrong chain). Got: 328 holders, supply 1B, top1 **30.7%**, top10 39.8%, top100 90%, Gini 0.519. Could NOT confirm mint/renounce status — page didn't surface it. Top1 concentration high; could be Uniswap v3 pool (trading venue confirmed = Uniswap v3) or could be team/insider wallet — couldn't resolve which. Per skill rule, unverifiable ≠ assumed clean. **FAIL — genuinely unverifiable, not confirmed malicious.**
5. **Network** — not SOL/BNB/Base. Override thesis: brand-new (11 days old) L2 launched by a public company (NASDAQ: HOOD) with major DeFi partners (Uniswap, Chainlink, BitGo, Alchemy) at mainnet launch — legit first-mover surface, not a random unknown chain. Override accepted.
6. **Social (X)** — active, not abandoned, but account only 2 days old — thin history to judge legitimacy on.

**Fomo cross-check:** 13 thesis entries in your feed, all today/yesterday, repeating "first mover MPP+x402" narrative. Mixed trader PnL (+84%, -46%, -27%, +81% across different entries) — no consensus direction. One note: "2.8% dev supply burned ($1900)" — minor transparency signal, unverified independently.

**Verdict: FAIL — soft.** Driver is Criterion 4 (contract unverifiable, not confirmed bad) — real product/RFC/SDK signal present, team anon but not zero-substance, network legit override. This is the "unverifiable contract + real technical signal" soft pattern from your $AssetH/$HOODETF precedent, not a proven-bad pattern. Worth your own manual contract check (renounce status, holder ID) before sizing in — 30.7% top1 is the thing I'd want resolved.

Skipping formal 7-criterion scoring table since exclusion FAILed (per skill: scoring runs on PASS only) — flagging qualitatively instead per above.


## 2026-07-13 — $COMPUTE (auto-scouted via fomo alerts poll)

## COMPUTE (ComputeHood) — External Candidate DD

**Skip sourcing order** (external mode). Ran: X activity gate → 6 hard exclusion → fomo cross-check → 7 scoring criteria.

**Network correction:** not generic "Base perps" — confirmed real chain: **Robinhood Chain** (own L2, chainID 4663, RPC `rpc.mainnet.chain.robinhood.com`, explorer `robinhoodchain.blockscout.com`, bridged from Base). Launched ~5 days ago, endorsed directly by Robinhood CEO Vlad Tenev (quoted tweet found: "we're building robinhood chain to be the best chain for RWA... works great for memes too"). Outside SOL/BNB/BASE strict set → Network Override needed (see below).

### Activity Gate (X)
Official @ComputeHood account: verified, created 2026-07-09 (4 days old), 992 followers, 126 tweets, last post **hours old** (2026-07-13 01:35 UTC). CA in bio matches candidate address exactly. **PASS.**

### Hard Exclusion (6 criteria)
1. **MC/stage (passive)** — no MC figure seen in any pulled data. **N/A**, not FAIL.
2. **Dev/team activity** — no GitHub (searched, none found — normal, not a fail). Multiple real feature-ship posts/day (Portfolio X-RAY, SWARM mode, After Hours) within window. **PASS.**
3. **Team credibility** — anon team, but product signal strong: live working web app (computehood.com, real described features, not placeholder), matches "exceptionally strong product" carve-out. **PASS.**
4. **Contract red flags** — real check done: RPC `eth_getCode` shows EIP-1167 minimal-proxy clone (common factory pattern, not inherently malicious) pointing to impl `0x7777C874...e8333`. `totalSupply()` via direct RPC call matches Blockscout's reported 1B supply exactly (CA not mismatched, unlike past $AssetH case). `owner()` returns zero address (no active privileged owner / consistent w/ renounced). Holder dist: 924 holders, top holder is Uniswap V2 LP (~16.2%, normal AMM behavior), largest non-pool wallet ~3.5% — no extreme concentration. **Caveat:** explorer's contract-verification/source endpoint returned server errors (new-chain indexing immaturity) — could not confirm verified source code directly; stating this gap explicitly rather than assuming clean. **PASS w/ stated gap.**
5. **Network** — not SOL/BNB/BASE. Override thesis: institutionally-sanctioned brand-new RWA chain, CEO-confirmed, massive organic traction (one intro tweet on the chain hit 341K views). Accepted as override.
6. **Social presence (X)** — active, verified, real-looking engagement ratios (40-80 likes/tweet, proportionate retweets/views, no bot-swarm signature). **PASS.**

No hard-exclusion FAIL triggered. **Exclusion status: PASS.**

### Fomo cross-check
`fomo thesis` pull shows multiple independent traders (exploit, youwish, iamthanh, BitmanTW) bullish, citing "real utility for the rh chain," "most cracked dev team," fast shipping cadence — consistent with X findings, no independent bearish signal surfaced.

### Scoring (1-5)

| Criterion | Score | Note |
|---|---|---|
| Meta relevance | 5 | Direct fit — built specifically for Robinhood Chain, the single hottest live narrative right now |
| Team activity (code) | 2 | No GitHub to verify; only marketing-stated shipping cadence |
| Social presence (X) | 4 | Active, verified, legit engagement, but account only 4 days old |
| Product substance | 4 | Live working terminal w/ specific named features (Portfolio X-RAY, SWARM), not a thin wrapper |
| Stage | 5 | Chain itself ~5 days old; this is near-first infra on it |
| Network fit | 3 | Override accepted, but still outside SOL/BNB/BASE core set |
| Leader affiliation | 3 | No confirmed direct partnership w/ Robinhood the company — independent 3rd-party tool riding the ecosystem name (not a false-impersonation pattern like $RVI, just proximity branding). Indirect novelty (multi-agent AI terminal) counts positively |

**Overall: ~3.7/5. Confidence: Emerging** — real product + right timing + clean-looking contract, but anon team, unaudited code claims, and brand-new chain infra risk keep it short of Strong.

**Thesis:** AI quant-intelligence terminal purpose-built for Robinhood's brand-new RWA chain, riding the single hottest live narrative at near-day-one stage, with a genuinely working product (not just hype) and a clean on-chain footprint — but anonymous team and unverifiable code claims mean this needs your own liquidity/price check before sizing.


## 2026-07-13 — $ROBINFUN (auto-scouted via fomo alerts poll)

## ROBINFUN — External Candidate DD

**Network correction:** not Base itself. "Robinhood" (fomo networkId 4663) = **Robinhood Chain**, a brand-new L2 (chain ID 4663, RPC `rpc.mainnet.chain.robinhood.com`, explorer `robinhoodchain.blockscout.com`) built by Robinhood Markets (Vlad Tenev tweeted about it 2026-07-08). Live since ~July 1. Not SOL/BNB/BASE → needs Network Override (granted below).

**Activity gate (X):** @robinfunxyz — verified, created Jun 16 2026, 2,709 followers, 209 tweets. Last post: today (Jul 13, 02:07 UTC). Well inside 3-day window. PASS.

**Hard exclusion criteria (6):**
1. **MC/stage (passive)**: Blockscout token endpoint (queried for contract check, not price lookup) shows `circulating_market_cap: $269,150`. Matches site's own "$268.9k LP burned" claim. Early-stage, not established — no FAIL.
2. **Dev/team activity**: Daily posts, real substance — new staking mechanism (ETH fee-revenue share, 14–60 day locks), audit-in-progress, chain-volume stats. PASS.
3. **Team credibility**: Anon team, no named backer — but exceptionally strong product/code signal (see below) triggers the exception clause. PASS.
4. **Contract red flags — real verified check**: Pulled bytecode direct via RPC `eth_getCode` + Blockscout. No `owner()`, no `mint()`, no `renounceOwnership()` selectors present at all — contract has no admin surface by design. Holder concentration: top holder is the UniswapV2Pair itself (~10.5%, expected/LP); largest actual wallet holds 3.59%; 1,741 holders total. `is_scam: false`, `reputation: ok`. Clean. PASS.
5. **Network**: override applied — see thesis.
6. **Social presence (X)**: verified, active daily, real engagement (35–76 likes/post), no hype-spike-then-abandon pattern. PASS.

**Fomo cross-check**: `opencli fomo thesis` confirms trader @BitmanTW's own thesis + a second follow-up post ("dev will make staking live... per Telegram"). His position: $1,417.28 sized, +42.37% pnl (self-reported, not independently verified) — corroborates this isn't a fabricated alert.

**Network Override thesis**: Robinhood Chain is real infra from a NYSE-listed company (Robinhood Markets), not a narrative-only claim — CEO publicly confirmed it. RobinFun is the flagship pump.fun-style bonding-curve launchpad on this chain (454 tokens launched, $175.4k 24h platform volume, fair-launch/no-presale/100%-LP-burn model), occupying the same first-mover slot pump.fun held on Solana. Concrete, checkable, not narrative-only.

| Token | Network | Meta Fit | Team Activity (code) | Social Presence (X) | Product Substance | Stage | Leader Affiliation | Overall Score | Exclusion Status | Thesis |
|---|---|---|---|---|---|---|---|---|---|---|
| $ROBINFUN | Robinhood Chain (4663) — override applied | 5 — flagship launchpad token of the chain itself | 3 — no public repo, but verified contract + shipped staking feature in progress | 4 — verified, active daily, real engagement | 4 — working bonding-curve launchpad, real volume/graduations, no-mint/no-owner contract | 5 — chain is 13 days old, RobinFun already flagship | 3 — override granted, not auto-full-marks | **4.0** | **PASS** | Native launchpad token for Robinhood Markets' new L2; verified no-admin contract, real on-chain usage, ETH-revenue-share staking shipping — early infra play, not a copycat. |

Confidence: **Emerging** (real product + verified contract, but anon team, self-reported volume/pnl figures, staking contract audit not yet complete).


## 2026-07-13 — $uhood (auto-scouted via fomo alerts poll — FAILED exclusion criteria (soft/inconclusive), needs your own DD)

## $uhood (UHOOD) — External Candidate DD

**Network correction:** not Base — chainId 4663 = **Robinhood Chain**, a real new L1/L2 Vlad Tenev (Robinhood CEO) confirmed building, live ~5 days (launched ~Jul 8). fomo's networkId=4663 checks out.

**Activity gate (X):** PASS. @GetYourHood posting multiple times/day, last post hours old (Jul 13 03:45 UTC), active in replies.

**Hard exclusion (6 criteria):**
1. MC/stage (passive-only, from blockscout token endpoint pulled during contract check, not a dedicated price query): exchange_rate $0.00043118 × 1B supply ≈ **$431K FDV**, no circulating_supply data. Snapshot 2026-07-13 03:56 UTC — stale fast, verify yourself. Very early stage.
2. Dev/team activity: no GitHub, but real public ops — stated $25K rev/48h, buyback+liquidity flywheel posts, contract-verification announcement, partner shoutout (@robinscanio). PASS per your no-GitHub-required calibration.
3. Team credibility: anonymous team, no named backer, but real product+revenue signal present → does not meet FAIL bar (needs all three).
4. **Contract check: PARTIAL.** Holder dist clean (top holder = Uniswap V3 pool ~8%, no single-wallet dominance in top 10, 1267 holders), blockscout `is_scam:false`/`reputation:ok`. But mint-authority/ownership-renounce check **could not be verified** — blockscout's smart-contract + address endpoints both 500'd (v1 and v2 API), genuine backend failure not a dodge. Flagging as unconfirmed, not assumed clean.
5. Network: not SOL/BNB/BASE → override needed. Override thesis: Robinhood Chain is a major-brand-backed new chain (confirmed via Tenev's own tweet), high organic attention at launch — analogous to being early on Base at its own genesis. Accepted.
6. Social (X): active, real handle since 2022 (repurposed, not a throwaway new account), no abandonment pattern. PASS.

**FOMO cross-check:** thesis feed is pure PnL chatter — traders down 33%/54%/66%/73%/75%, one "rug coming" FUD comment, one "final bull" hopium comment. No independent trader thesis beyond price talk. Heavy volatility/red sentiment among holders is a real signal, not noise.

**Exclusion verdict: FAIL — soft.** Driven by Criterion 4 (contract mint/ownership genuinely unconfirmable due to explorer API failure, not a confirmed red flag). Real product substance (ENS-analog domain/identity marketplace native to a legit new chain) + active team comms keep this out of hard-FAIL territory.

**Scoring (since soft, not hard):**
| Criterion | Score | Note |
|---|---|---|
| Meta relevance | 5/5 | literally IS the Robinhood Chain meta |
| Team activity (code) | 2/5 | no GitHub, ops-only signal |
| Social presence (X) | 4/5 | daily activity, real engagement |
| Product substance | 4/5 | ENS-analog domain infra, stated revenue+buybacks |
| Stage | 5/5 | chain 5 days old, $431K FDV |
| Network fit | 2/5 | override applied, not SOL/BNB/BASE |
| Leader affiliation | 3/5 | native infra on Robinhood-founder-confirmed chain, no direct $uhood↔Robinhood Markets partnership stated |

Overall: **3.5/5**, confidence **Speculative** (real product signal, but anon team + unconfirmed contract mint status + brand-new volatile chain + heavy red PnL among existing holders).


## 2026-07-13 — $CHIRPS (auto-scouted via fomo alerts poll)

## $CHIRPS — External Candidate DD

**Network correction**: not Base. Robinhood Chain (own L2, `robinhoodchain.blockscout.com`), networkId 4663 confirmed via fomo.family thesis endpoint + Blockscout explorer link on chirps.art. Flag this — user's assumed "Base perps" wrong.

### Activity Gate (X-only)
Last post 2026-07-13T08:26 UTC (today) — daily posting cadence since account creation 2026-07-10. PASS.

### Hard Exclusion (6 criteria)
| # | Criterion | Verdict | Evidence |
|---|---|---|---|
| 1 | MC/stage (passive) | N/A | No MC figure passively present in any data pulled |
| 2 | Dev/team activity | PASS | No GitHub, but daily X posts + same-day technical security responses (contract-level detail) — real signal |
| 3 | Team credibility | PASS | Anon team, no named backer, BUT strong verified code signal overrides |
| 4 | Contract red flags | PASS (verified) | Blockscout source verified, matches `Chirps.sol`. `eth_call owner()` → `0x0` (renounced). Top holder = Uniswap V4 PoolManager (12.9%, i.e. the pool itself, not a wallet); next-largest wallet 2.78%. 687 holders. No honeypot indicators found |
| 5 | Network | override needed | Robinhood Chain ≠ SOL/BNB/BASE. Override thesis: this is fomo.family's own native chain — the alert itself originated there |
| 6 | Social presence (X) | PASS, but thin | Verified account, but only 3 days old (created 2026-07-10), 269 followers. Active daily, no abandonment, no purchased-follower red flag observed |

Overall exclusion: **PASS** (network needs the stated override, not a fail).

### Fomo cross-check
Real trader activity on this exact token — `bigslime` (thesis source) sitting at -9.6%/-$283 on a live $2,670 position (not hype-only, real skin in game), `chrollo0o0` +38%/+$302. Other comments ("UPEG ON RH", "wtf is this") = organic trader chatter, not coordinated spam.

### Product substance
Real, specific mechanism: custom Uniswap V4 hook (`ChirpsHook`) that mints deterministic on-chain pixel-bird SVG art 1:1 with token transfers from the pool, plus anti-whale `maxBuy` decay logic. Dev answered a detailed on-chain security challenge (from a separate account, in Chinese) point-by-point citing exact function names/modifiers — verified against actual source, all claims checked out.

### Scoring (7 criteria, 1-5)
1. Meta relevance: **N/A** — no established meta context this session; ask user if this maps to a known narrative
2. Team activity (code): **N/A** — no GitHub repo to audit
3. Social presence (X): **3/5** — legit, active, technically engaged, but 3-day-old account, thin follower base
4. Product substance: **4/5** — genuinely specific custom hook mechanism, verified on-chain, not a template
5. Stage: **5/5** — extremely early (3-day-old contract/account, secondary-market listing still "coming days" per today's tweet)
6. Network fit: **2/5** — non-SOL/BNB/BASE, override applied (fomo's native chain)
7. Leader affiliation: **3/5** — genuine technical dependency on Uniswap V4 hook architecture (indirect evidence, not just narrative)

**Overall**: ~3.4/5 on scored criteria. **Confidence: Speculative** — real, verified technical substance, but account/contract only 3 days old, no track record yet.


## 2026-07-13 — $CHIRPS (auto-scouted via fomo alerts poll)

## CHIRPS ($CHIRPS) — External Candidate DD

**Network correction:** not Base. Source is Robinhood Chain — Robinhood's own L2 (Arbitrum-Orbit, chain ID 4663, mainnet live since ~Feb 2026, explorer `robinhoodchain.blockscout.com`). fomo's networkId=4663 = this chain, not Base perps.

**Activity gate (X):** @chirps_rh created 2026-07-10 (3 days old), 34 tweets, actively posting today (last post ~08:26 same day) — PASS gate, but account age itself is a real thinness flag.

**Hard exclusion criteria (6):**
1. MC/stage — no passive figure anywhere in data read. N/A.
2. Dev/team activity — dev posting live, answering technical FUD w/ specifics same day. PASS.
3. Team credibility — anon dev, no named backer, BUT strong verified code signal (see below). PASS (per rule: strong product/code signal offsets anon+no-backer).
4. Contract red flags — **real Blockscout check done**: source verified (`Chirps.sol`), `owner()` eth_call returns `0x0` → ownership genuinely renounced. Fixed 10,000 supply, no mint function beyond constructor. Top holder (13.5%) is the Uniswap V4 `PoolManager` contract itself (liquidity, not a whale); largest actual holder ~2.8%; 697 holders total. No honeypot/concentration red flag. PASS.
5. Network — Robinhood Chain, not SOL/BNB/BASE → needs explicit override. No override thesis given by source trader. My own override reasoning: real deployment on a major regulated brokerage's own L2, verifiable technical dependency (not narrative-only) — I judge this enough to proceed, but flag it as the weakest, most subjective pillar here — your call to weight it.
6. Social presence (X) — active, not abandoned, but very new/small (269 followers). PASS gate, flag as thin.

**Fomo cross-check:** thesis pulled directly from source (@imposterDiary + ~12 other independent fomo traders posting/reacting within same few-hour window, real positions ranging -28% to +35% PnL) — genuine multi-trader activity, not single-account hype.

**Product substance:** real mechanism — ERC20 (`Chirps`/`CHIRPS`) that mints a 1:1 generative pixel-art "Chirp" NFT-style trait set per token held, burns on sell, fixed 10k supply, Uniswap V4 hook-gated launch with anti-snipe max-buy ramp. Not a thin wrapper. No public GitHub found (site doesn't link one) — code-audit follow-on skipped, N/A rather than fail per this mode's calibration.

| Token | Network | Meta Fit | Team Activity (code) | Social Presence (X) | Product Substance | Stage | Leader Affiliation | Overall Score | Exclusion Status | Thesis |
|---|---|---|---|---|---|---|---|---|---|---|
| CHIRPS | Robinhood Chain (4663) | 4/5 — early Robinhood-Chain-native play | 3/5 — verified on-chain source, no public repo | 3/5 — active but 3-day-old, 269 followers | 4/5 — real generative-art+V4-hook mechanic, verified renounced/clean contract | 5/5 — days-old, dev still firefighting launch FUD | 2/5 — built on RH's chain (real, verifiable) but no actual RH partnership; `_rh` handle rides brand adjacency, not confirmed affiliation | 3.2 | **PASS** (network needs override, applied w/ caveat) | Generative pixel-bird ERC20 on Robinhood's new L2; dev publicly and specifically rebutted a contract-FUD thread same-day (renounced ownership, non-ERC721 mechanic explained), contract check confirms renounced + no concentration; thin only on team-anonymity + account age. |

Confidence: **Emerging** (real verified mechanism + clean contract, capped by anon team, 3-day-old account, and unresolved network-override judgment call).


## 2026-07-13 — $ROBINRPC (auto-scouted via fomo alerts poll — FAILED exclusion criteria (soft/inconclusive), needs your own DD)

Correction found + full DD done. Network label wrong — not "Base perps," it's Robinhood Chain (real new L2, chainId 4663), confirmed legit via @vladtenev (Robinhood CEO, verified, acct since 2012, 721K followers) tweeting he's building it. Memecoins became the emerging meta on it days ago.

**Activity gate (X-only):** @TheRobinRpc — created 2026-07-10 (3 days old), 112 followers, 65 tweets. Posts today (2026-07-13), yesterday, day before. Within window. PASS gate, but account is thin/new — caveat.

**Hard exclusion (6 criteria):**
1. MC/stage: no passive figure anywhere (fomo log shows `usdAmount: null` both times). N/A, not FAIL.
2. Dev/team activity: real — live interactive RPC console works, 28 documented methods, active build-in-public posts ("API dashboard coming together," "shipped improvements"). No GitHub found under "robinrpc" (not itself a fail). PASS.
3. Team credibility: anonymous, no named backer, but product substance real (working console, not vaporware). Borderline PASS.
4. **Contract red flags — FAIL.** Checked robinhoodchain.blockscout.com (real explorer, not Base mainnet — my first Basescan check was wrong chain). Token: 1B supply, 251 holders, ERC-20, **`is_verified: false`, no source, no compiler info**. Top holder address holds **~391.77M tokens (~39% of supply)** — that address is itself an unverified contract, purpose unconfirmed (could be launchpad bonding-curve reserve, since chain has a "pump.fun-like" launchpad per CT chatter — or could be team/insider). Can't distinguish without source. Real check performed, genuinely unconfirmable, not assumed clean.
5. Network: not SOL/BNB/BASE technically (separate L2). Override justified — Robinhood Chain has a real, major, verified institutional backer (Robinhood's own CEO) and a live emerging meta.
6. Social presence: account exists, posts daily, no abandonment pattern — technically passes, but only 3 days old.

**Fomo cross-check:** trader @BitmanTW (source of this alert) has held since 2026-07-12 ("this is the dip I believe"), still holding as of today's thesis restate. Position currently **-7.25% pnl** (was -10.4% yesterday). Real trader conviction, but currently underwater.

**Verdict: FAIL on Criterion 4, severity soft.** Not proven-bad (no confirmed rug marker, no proven copycat — RobinRPC doesn't impersonate Robinhood, it's transparently a dev tool for Robinhood Chain), just genuinely unconfirmable contract + thin account age. Real product substance present. Fits soft-FAIL pattern per your standing correction (own-your-DD, don't auto-suppress).


## 2026-07-13 — $CVT (auto-scouted via fomo alerts poll)

**Coverage:** X-only activity gate + list-quality file not relevant (external mode, no sourcing lists). Direct research: twitter-cli search (ticker + CA), official account profile/timeline, GitHub API, Solana RPC direct query, fomo thesis pull. Network label wrong in brief — CA is Solana-format, not Base. Corrected below.

## Findings

**Exclusion gate: PASS**

1. Activity gate (X): official acct @LaunchCovenant last post 2026-07-12, today 2026-07-13 → 1 day. Inside 3-day window. PASS.
2. Dev/team activity: GitHub real, not fake. 8 commits, created 2026-07-04, last commit 2026-07-07. Founder (Alex Salsali) does video interviews, X posts near-daily. Not dead.
3. Team credibility: founder named + interviewed on video, not fully anon. PASS.
4. Contract red flags (Solana RPC direct query, verified): mintAuthority null, freezeAuthority null — both renounced. No mint-rug possible. Top holder ~30% supply traces to a token account whose decoded owner authority = its own address (self-referential PDA pattern, not standard wallet) — reads as vault/locked-reserve, matches trader's own "53% circulating" claim, not confirmed insider whale. No honeypot marker found. PASS.
5. Network: CA is Solana format (base58, SPL mint), NOT Base as candidate brief said. Corrected network = solana. Full marks, no override needed.
6. Social presence: 1102 followers, 398 tweets, engagement proportionate (10-45 likes / 1-2.5k views range) — no bot-inflation smell. PASS.

**Fomo cross-check:** `opencli fomo thesis` → EMPTY_RESULT, no thesis posts exist. Matches brief's placeholder note.

**Product substance:** Real — "agentic governance layer" open-source framework (hooks, agent registry, 12 agents, 16 commands), npm-distributed. Named claimed integrations: Aquaflow (wastewater analytics, $25K CAD pilot stated), theLobbySolana (Covenant holds 10% stake, per their own tweet), capix_ai (claims production use). These are specific claims from project's own account, not independently verified beyond that.

## Scoring (7 criteria, 1-5 each)

| Criterion | Score | Note |
|---|---|---|
| Meta relevance | 4 | Direct fit, AI-agent-infra narrative |
| Team activity (code) | 3 | Real but GitHub stale 6 days as of today |
| Social presence (X) | 3 | Real, modest size, not viral |
| Product substance | 4 | Specific claims, real repo, not vague |
| Stage | 4 | Early — fomo net-buy only $2502/30d, thin volume |
| Network fit | 5 | Solana, full marks |
| Leader affiliation | 2 | No confirmed big-name partner; Lobby/Aquaflow real but small |

Overall ≈ **3.6/5**. Confidence: **Emerging**.

MC note: trader tweet 2026-05-19 stated "$CVT at 588k" — 2 months stale, self-reported, not verified. No fresher passive figure available. Treat as historical only.

## 2026-07-13 — $PENNY (Penny4Thots)

- **Found via**: token-scout, DEEP-HISTORY MODE, Robinhood meta scan, Tier 1 X lists (`@penny4thots_` surfaced on Utility 8-member list)
- **Meta**: Robinhood Chain (4663) — prediction markets on Robinhood's tokenized-stock rails
- **Network**: Robinhood Chain (4663) — CA `0x6924315c4bf46e4b43c980fbd98c87914eca787e`
- **Meta fit**: Direct — "create a market on anything, use any asset, earn fees" on top of RH's own now-tradeable stock tokens (NVDA/TSLA/AAPL); agent-composable via a published `skill.md` (market creation/voting/resolution programmatically accessible); resolution via multi-model AI consensus (Anthropic/Grok/Deepseek/OpenAI/Perplexity)
- **Social presence (X)**: verified, 6,411 followers, 985 tweets, active. Account itself dates to 2010-12-01 — a repurposed/renamed legacy handle, not a fresh account. Neither confirmed clean nor confirmed suspicious; noted as a pattern worth knowing, not scored as a fail on its own.
- **Dev claims (unverified)**: "on CT since 2010," "previously shipped BattleDogs Arena across three chains," "310 commits and still going" — none of these independently checked this session (no GitHub search run).
- **Contract check (partial)**: Blockscout — 155 holders, 3,155 transfers, reputation flag "ok", no scam flag. Top holder (~36% of 1B supply) is an **unverified contract** (likely LP/pool, not confirmed). Burn address holds ~4.3%. Mint/renounce status not explicitly checked.
- **Exclusion status**: not run to completion — full 6-criteria HARD EXCLUSION pass and SCORING criteria not completed.
- **User decision (2026-07-13): NOT INVESTING.** No reason logged beyond the decision itself — treat as closed, do not resurface as an active candidate.

## 2026-07-13 — $NOXA (Noxa.fi)

- **Found via**: token-scout, DEEP-HISTORY MODE, Robinhood meta scan — surfaced on both Tier 1 (Utility 23-member) and Tier 2 (utility KOLs) lists
- **Meta**: Robinhood Chain (4663) — DegenFi launchpad + DEX, self-described "always first on new blockchains"
- **Network**: Robinhood Chain (4663) — CA `0x6778980c66bcd9A8F74D73BD1b608483c40E8DdE` (found via Tier 2 list pull, not available at first pass)
- **Meta fit**: Emerging-launchpad play riding the chain generally, not a Robinhood-specific mechanism — team/brand predates Robinhood Chain (multichain, "always first on new blockchains")
- **Social presence (X)**: `@Noxa_Fi`, verified, 22,186 followers, 761 tweets, account since 2024-05-25 (2yr+) — established brand, real site (noxa.fi)
- **Product substance claims (self-reported, unverified/stale-flagged)**: "$13M protocol fees in a few days," "270,492 active wallets," "~$6-8M mcap" (figures vary by source/date across different posts — flag inconsistency), "40% burned by team" (per one trader's post, not confirmed against contract)
- **Contract check**: NOT run — CA only obtained this session via Tier 2 pull, no block-explorer check performed yet
- **Exclusion status**: not run to completion — full 6-criteria HARD EXCLUSION pass and SCORING criteria not completed
- **User decision (2026-07-13): REVIEWING** — user is doing own DD in parallel, not yet decided. Keep as active candidate pending outcome.

## 2026-07-13 — $HOODBOY (Robinhood Cowboy)

- **Found via**: token-scout, DEEP-HISTORY MODE, Robinhood meta scan, Tier 2 X lists (utility KOLs list) — single third-party mention, followed up on user request
- **Meta**: Robinhood Chain (4663) — Virtuals Protocol-launched agent token
- **Network**: Robinhood Chain (4663) — CA `0x952ef66bb953c38fad9e57832eb0c4100f65af30`
- **Official account**: `@robinhoodcowboy` ("Robinhood Cowboy"), dev `@kyb_eth` ("Kyle", Farcaster-linked, X handle since 2011 — aged/repurposed, same pattern as $PENNY's handle)
- **Activity gate (X)**: PASS technically — posted today (2026-07-13). Account itself very thin: created 2026-07-09 (4 days old), 117 followers, 23 tweets total.
- **Product substance — real gap**: the only concrete claim ("Robin's decentralized perpetual contract DEX") came from an unrelated third-party account, never repeated or confirmed by the project's own account. `@robinhoodcowboy`'s own posts are consistently vague marketing language ("building the next generation of decentralized [trading]," "seamless trading experience," "Something is coming," "90% for completion") — zero specific technical description found from the primary source. Same thesis/product-mismatch pattern as $VENA (2026-07-12 backfill).
- **Contract check**: standard Virtuals Protocol minimal-proxy clone deployment (matches known legitimate factory template, same class as $COMPUTE's launchpad template — not bespoke/suspicious). `creation_status: success`, Blockscout reputation flag "ok", 167 holders, 7,388 transfers. **Top holder controls ~54.2% of supply in a contract** — likely the bonding-curve reserve (standard pre-graduation pattern for this launch type) but not confirmed; genuinely unresolved, not assumed clean.
- **Fomo cross-check**: zero mentions across 421 local accumulated alerts — no trader activity or thesis on this token at all.
- **Team credibility**: dev not fully anonymous (named, Farcaster-linked) but no external verification of credentials or named backer.
- **GitHub**: none found — normal for a Virtuals-launched agent token, not scored as a fail per current criteria.

### Scoring
| Criterion | Score | Note |
|---|---|---|
| Meta relevance | 3 | On-chain, generic "trading" framing, not a Robinhood-specific mechanism |
| Team activity (code) | 1 | No code artifact found anywhere |
| Social presence (X) | 2 | Active but thin — 117 followers, 4 days old, vague content |
| Product substance | 2 | Core claim is third-party-only, unconfirmed by primary source |
| Stage | 4 | Very early, day 3-4 |
| Network fit | 5 | RH-chain override, same precedent as other RH candidates |
| Leader affiliation | 2 | Real Virtuals launch, but no confirmed Robinhood-specific partnership |

**Overall ≈ 2.7/5. Confidence: Speculative. Exclusion status: soft-FAIL** (Criterion 4 — unresolved 54% concentration in unconfirmed-purpose contract; compounded by unconfirmed product-substance claim). Not proven-bad, surfaced per standing policy, but weakest lead of the full Robinhood-meta sweep this session.

## 2026-07-13 — $HOODL (Diamond Hands)

- **Found via**: `x-list-triage.sh` Tier 2 recovery, Robinhood meta scan — Tier 2's handle-resolution heuristic initially resolved the wrong account (`@HOODLonRH`, a decoy/parody-shaped account with an unrelated pun bio), producing a false "confirmed meme" verdict. User supplied the correct handle (`@RH_HOODL`) directly — real process gap: ticker-substring handle matching isn't disambiguating enough when multiple accounts share the substring.
- **Meta**: Robinhood Chain — token launchpad
- **Network**: Robinhood Chain — CA `0xda436fa313855d1885e8797ec9fe4f34cf51e37f`
- **Official account**: `@RH_HOODL`, verified, created **2026-07-13** (today), 69 followers, 15 tweets, site hoodl.io
- **Product substance**: real and live, not just announced. Own posts describe a functioning fee-sharing launchpad mechanism: "10% of all launchpad fees are used [for protocol buybacks]," a confirmed real burn event ("5.1% is now gone forever"), "Robinhood chain launchpad made easy for developers." Independently corroborated by at least 2 other traders describing the same mechanism unprompted ("$HOODL powers a fee-sharing launchpad on Robinhood Chain where every trade [funds buybacks]," "New launchpad on Robinhood just went live... has the best features").
- **Contract check (completed)**: `owner()` direct RPC call **reverts** — different contract pattern than the standard Ownable check used elsewhere this session (e.g. CHIRPS/uhood returned `0x0`), genuinely inconclusive, not confirmed renounced or exploitable. Top holder controls **73.6%** of supply in a contract — high, but consistent with an early bonding-curve reserve pattern given only 34 total holders on launch day; the same shared-infra contract address seen holding small stakes in $HOODBOY and $RHAGENT also appears here in third position, supporting "real platform infrastructure," not insider concentration — still a real, unresolved number, not dismissed.
- **Team credibility**: fully anonymous, no named individual or notable backer found — but real, strong, live product signal (confirmed on-chain burn, described functioning fee-sharing mechanism) exempts this from Criterion 3's auto-fail per current calibration.
- **GitHub**: none found — not disqualifying per current criteria.
- **Fomo cross-check**: zero mentions in local static snapshot (expected — too new, and poll was paused).

### Scoring
| Criterion | Score | Note |
|---|---|---|
| Meta relevance | 5 | Direct Robinhood-chain-native launchpad |
| Team activity (code) | 1 | No GitHub/code found |
| Social presence (X) | 3 | Active, verified, but very thin (69 followers) |
| Product substance | 4 | Live, working, real on-chain burn already occurred |
| Stage | 5 | Launched today, 34 holders — earliest possible |
| Network fit | 5 | RH-chain override, same precedent as other RH candidates |
| Leader affiliation | 2 | No confirmed Robinhood partnership, no named backer |

**Overall ≈ 3.6/5. Confidence: Speculative. Exclusion status: soft-FAIL** (Criterion 4 — unresolved `owner()` revert + 73.6% concentration, neither confirmed malicious). Genuinely one of the earliest live finds this session — real revenue mechanism already operating on launch day, but real concentration risk left unresolved.

## 2026-07-13 — $BITAGENTS (Bit Agents)

- **Found via**: `x-list-triage.sh` 300-limit scan, Robinhood meta sweep — Tier 1 keyword-survived, full DD run on user request
- **Meta**: swept into the Robinhood-adjacent scan via incidental mention only — **not actually a Robinhood Chain project**
- **Network**: **Solana** — CA not found this session, genuinely unresolved
- **Official account**: `@BitAgentsApp`, verified, created 2026-06-09, 485 followers, active daily through today (2026-07-13). Site bitagents.app.
- **Team credibility**: named founder, **Zeya Rabani** (`@ZeyaTheZeya`) — GitHub handle `ZeyaRabani` matches exactly, real cross-platform identity, not anonymous. Presented at Imperial Hackathon, pitch day with `@SuperteamUK`.
- **GitHub (real, substantive)**: `ZeyaRabani/BITAGENTS`, created 2026-06-10, pushed 2026-07-09. Real working-code commits: "Open EasyA Analysis Agent for all to use," "Fix limit order execution bug," "Update DCA Agent UI" — genuine trading-agent functionality, not vaporware. Separate `ZeyaRabani/BITAGENTSGITBOOK` docs repo also exists.
- **Backing**: EasyA (known Web3 education/hackathon accelerator) — real grant program context ($200k+ awarded, $350k+ distributed per EasyA's own published numbers), not self-reported by BitAgents.
- **Real B2B partnerships**: `@capix_ai`, `@EZ_Screener` — "onboarded our first B2B EasyEco partner," "20 SOL in volume processed by our first agent."
- **Contract check**: CA not found this session — flagged explicitly as unresolved, not assumed clean.
- **Fomo cross-check**: zero mentions in local static snapshot.

### Scoring
| Criterion | Score | Note |
|---|---|---|
| Meta relevance | 1 | Not Robinhood Chain at all — wrong meta |
| Team activity (code) | 4 | Real, substantive, working features |
| Social presence (X) | 4 | Active daily, real partnerships |
| Product substance | 4 | Working DCA/analysis/limit-order agents |
| Stage | 3 | Building since at least Jul 3, not day-one fresh |
| Network fit | 5 | Solana, full marks generally |
| Leader affiliation | 3 | Real EasyA backing, real B2B ties |

**Overall ≈ 3.4/5. Confidence: Emerging — as a standalone project.** Legitimate, well-run team with real code and real accelerator backing — but **not a Robinhood-meta candidate**; only surfaced via an incidental mention. Worth remembering separately if an AI-agent-on-Solana meta ever gets scouted.

## 2026-07-14 — Robinhood meta, deep-history scan, Tier 1 + Tier 2 X-lists

**Coverage**: Deep-history mode. All 6 Tier 1 lists + all 5 Tier 2 lists pulled via `opencli twitter list-tweets --limit 2000` (11 calls, serialized, ~22,000 tweets total — 2000/2000 ceiling hit on every list, confirming 2000 is a real, reachable ceiling for this adapter, not just the prior session's untested guess). `scripts/x-list-triage.sh` reduced 1,080 unique tickers → 138 keyword-survivors (325 screened, logged to `logs/scouted-tickers-dismissed.jsonl`; 546 low-mention Tier-2 candidates deferred, not dismissed). Applied a robinhood-meta relevance filter on top (55 tickers). Bounded generic-search sweep (`"robinhood token sale live"`, `"robinhood auction live"`) surfaced nothing new beyond the lists except `$ROBINSON` (burner-wallet faucet farm, no product signal, not pursued) and already-known `$RobinFlow`. 16 fresh candidates (not already in this log) got full batched DD (4 parallel subagents, 4 candidates each): `$ARCHER $ARROW $BNKR $BUY $CORTEX $HD $RHM $SANA $SPARKLE $STAR $SWCH $UP $VAULT $VEX $VRTN $APIMART`. Already-DD'd survivors from prior sessions not re-run: `$NAVEN` (PASS, 07-12), `$VENA` (PASS low-confidence, 07-12), `$RAXOL` (FAIL-soft, 07-12), `$RPP402` (FAIL-soft, 07-12), `$ROBINFUN` (07-13), `$AssetH` (FAIL-soft, 07-12, user already invested/profitable). Excluded as established/majors, not early-stage, no DD run: `$TAO` (Bittensor), `$WLFI` (World Liberty Financial), `$USDY` (Ondo), `$SPYx` (Backed Finance) — all referenced only comparatively in tweets, not native early-stage Robinhood-meta tokens.

### PASS — actionable
| Token | Network | Meta Fit | Team Activity (code) | Social (X) | Product Substance | Stage | Leader Affil. | Overall | Status | Thesis |
|---|---|---|---|---|---|---|---|---|---|---|
| **$HD** (HoodDomains) | Robinhood Chain (override: ENS-equivalent naming layer, structurally necessary) | 5 | N/A — no GitHub found | 5 | 4 | 5 | 2 | **4.2** | PASS | ENS-style `.hood` naming layer for Robinhood Chain. Account 12 days old, shipping daily (163 domains minted, live product demos today). Contract verified: 2,192 holders, ~$245K MC (consistent with a 2-day-old tweet figure), no honeypot markers, organic-looking holder spread. Soft caveat: OpenSea-listing claim not independently confirmed (one user complaint it wasn't live yet, unanswered by team). |
| **$VAULT** (VaultBags) | Solana | 5 | 4 — real GitHub (`lshades/vaultbags-skills`), commits from yesterday | 3 | 4 | 5 | 2 | **4.0** | PASS | Trading fees auto-buy RWA exposure (gold/S&P500/treasuries via $SPYx/$USDY) and distribute to holders. Mint + freeze authority **directly confirmed renounced via Solana RPC**. Still pre-graduation on pump.fun bonding curve — genuinely early. Soft caveat: hackathon-recognition claim overstated (dev's own tweet says still "eagerly waiting" on selection, not selected); holder concentration unverified (RPC rate-limited). |
| **$SPARKLE** (Sparkleware) | Robinhood Chain / Virtuals (override: serves the large, real Aeon Framework ecosystem) | 5 | 2 — real GitHub but single-bot-contributor daily cache jobs, 3 stars | 4 | 3 | 4 | 4 — confirmed public shoutout from @aeonframework (151K followers) | **3.4** | PASS | Skill-discovery/composition registry ("App Store for Skills") for AI agents, built on the real (independently verified) Aeon Framework. Thin but real infra, not pure narrative — corroborated in Aeon's own monorepo docs. Confidence: Emerging. |
| **$VRTN** (Vortano) | Robinhood Chain (override: Virtuals AgentTokenV4 deployment, direct technical link) | 4 | 4 — daily shipping (V2 AI-wallet + GPU/NPU marketplace) | 3 — unverified account, modest following | 4 | 2 — **already graduated with live Uniswap V2 LP + 692 holders, contradicting the seed data's "almost bonded" claim** | 3 | **3.3** | PASS (soft) | GPU/compute DePIN + AI wallet on Robinhood Chain. Real shipped product, but materially later-stage than initial signal suggested — re-stage as already-launched, not pre-launch, before sizing any entry. |
| **$SWCH** (SwitchesBoard) | Solana | 3 | 2 — no repo found; concrete shipping posts (VS Code extension, staking, referrals) substitute partially | 3 | 4 | 4 | 1 | **3.1** | PASS, flagged | AI-inference request-routing exchange. Dev @Matthew_kor is a **real, checkable identity** (multi-project Web3 history, not anonymous) — strongest team-credibility finding of the batch. Two explicit caution flags: (1) heavy third-party promotional-swarm pattern around the ticker looks like coordinated shilling even though the founder's own account is legitimate; (2) name-collision risk with the established, unrelated $SWTCH Switchboard oracle protocol. |
| **$APIMART** (API Mart) | Robinhood Chain (override: functioning non-speculative LLM-API-for-USDG marketplace) | 3 | 2 — no GitHub, product-update tweets only | 2 — real account but only 4 days old, too new to confirm durability | 4 | 5 — earliest of the batch, 332 holders | 1 | **2.9** | PASS (soft) | LLM API marketplace (350+ models) paid in $USDG on Robinhood Chain. Contract verified live with real tiered fee-discount tokenomics. Anonymous team is the main open gap — needs the user's own follow-up. |

### Note only — not fresh picks
- **$VEX** (Project:VEX, Virtuals/Robinhood Chain) — scores well (Meta 5, Product 4, Social 5, Leader 4 — confirmed Virtuals AgentTokenV4 + real KyberNetwork integration) but **already ran ~20-30x from launch to a self-reported $8.38M MC / 3,652 holders**. Past the "still early" window per the 50%-of-target rule of thumb. Useful as a bellwether reference for scoring other Virtuals-on-Robinhood-Chain candidates, not as a fresh entry.
- **$SANA** (Sanafi Onchain, Solana) — legitimate, mature, 14-month-old product (money app + bot API, live CASHCAT integration, CoinGecko/Jupiter-listed) but Meta Fit only 2/5 (tenuous — the Robinhood-meta tie is a single incidental integration) and Stage 1/5 (too established). Not an early-stage Robinhood-meta candidate.

### FAIL-soft — needs your own DD (per standing correction, not auto-excluded)
- **$ARCHER** (@ArcherAutomates) — "tokenized robot fleet on Robinhood," GPU-routing partnership with "Gridlock." Thesis is plausible but **zero corroboration found** for the Gridlock partnership claim, team fully anonymous, X account brand-new (~1-2 weeks old).
- **$STAR** (@Stargazer_did) — real, aged (Nov 2023) team with genuine conference/backer history (EthCC, Token2049, Microsoft for Startups), pivoted narrative to "first agentic intelligence layer on Robinhood Chain." Flagship claim (reads holders/bots/insiders across 7 chains) is unconfirmed beyond one narrow live tool. One independent trader flagged it alongside two others as "all feel like scams" — not proof, but a real negative signal worth weighing.

### FAIL-hard — suppressed (confirmed bad, not surfaced as candidates)
- **$ARROW** — confirmed unrenounced owner with live buy/sell-tax-manipulation power on its Robinhood Chain contract (verified via Blockscout source), plus a confirmed dual-CA ticker collision (two unrelated tokens sharing the ticker). One genuine positive found in DD (a real, dated, third-party-confirmed Robinhood-alum strategic advisor) does not override the contract-level red flag.
- **$BNKR** — confirmed to be the already-established, Base-native Bankr AI trading-agent product bridging its existing token to Robinhood Chain via LayerZero — not a new early-stage project.
- **$BUY** — no official project account, website, or contract locatable anywhere; effectively unsourceable.
- **$CORTEX** — flagship claim ("first AI agent in the Guinness Book") is fabricated/debunked (the real Guinness record belongs to Robinhood the company, unrelated); no official X account found; anonymous.
- **$RHM** (Rubicullus) — looked healthy in the sourcing data (active staking/treasury posts) but DD found a **team-admitted protocol collapse within the last 48 hours** ("the sell pressure at the end is the culprit, we own our mistakes"), with multiple holders posting near-total losses and an unanswered "is this abandoned?" reply from yesterday.
- **$UP** — no official account or independent corroboration found beyond a couple of bot/alert-account mentions; Robinhood Chain's own documented liquidity ecosystem (per Robinhood's own press/docs) doesn't list it.

**Note on the Moonshot vote-farming pattern**: present across several of these tickers as usual, disregarded per standing calibration — not weighted either direction.</new_string>
</invoke>



## 2026-07-14 — $Yarrow (auto-scouted via fomo alerts poll)

## Yarrow DD — EXTERNAL CANDIDATE MODE

**Network correction:** not Base. Contract check confirms 0x5d6f...b0970 = EOA/no-code on Base. Real chain: **Robinhood Chain (chain 4663)**, Robinhood Markets' own official L2 (confirmed via docs.robinhood.com/chain, robinhood.com support article — real product, not slang). Explorer: robinhoodchain.blockscout.com.

### 1. Activity Gate (X)
Official acct @YarrowTrade last post 2026-07-14 (today 2026-07-15). Within 3-day window. **PASS.**

### 2. Hard Exclusion (6 criteria)
| # | Criterion | Verdict | Evidence |
|---|---|---|---|
| 1 | MC/stage (passive) | PASS | fomo feed shows MC $63k-$74k range, 2026-07-14T19:xx trades. Matches Hammy's "sub 200k" claim. Not established. |
| 2 | Dev/team activity | PASS | No GitHub, but @YarrowTrade posted 6+ deep technical threads in 48h (invariant math, test-suite counts, live contract addr). Real, current, substantive. |
| 3 | Team credibility | PASS | Anon team, but product signal strong enough to override — cites specific test results (19/19, 23/23, 42/42 green), credits Percolator design (Anatoly Yakovenko/@toly) as basis, "rebuilt independently for EVM." Not vaporware talk. |
| 4 | Contract red flags | PASS (caveat) | Real blockscout check run. 313 holders. Top holder = LP contract (19%), #2 = dead/burn (4.9%), no wallet >4%. Sells executing normally on fomo feed (not honeypot). Source **unverified** — mint/renounce not independently confirmable from bytecode alone. Flag as unconfirmed, not bad. |
| 5 | Network | Override applied | Robinhood Chain ≠ SOL/BNB/BASE. Override thesis: real L2 shipped by a public company (Robinhood Markets/HOOD), not an obscure chain — first-mover perps protocol on a brand-new officially-backed chain is a legit early-stage angle. |
| 6 | Social presence (X) | PASS | @YarrowTrade created 2026-07-10 (5 days old), verified, 52 tweets, 282 followers, daily posts through 2026-07-14. |

**Exclusion status: PASS.**

### 3. Fomo cross-check
Multiple independent traders in fomo feed corroborate the "only Robinhood-chain perps play" thesis unprompted (bigslime: "only perps on RH", DegenToDisciple: "perps on rh"). Separate thread flags "Noxa is moving fishy" (Noxa = unrelated memecoin launchpad on same chain that shut down/rugged same week) — one commenter explicitly says "Noxa - Yarrow irrelevant," i.e. Yarrow not implicated. Worth knowing as ecosystem-risk color, not a mark against Yarrow directly.

### 4. Scoring
| Criterion | Score | Note |
|---|---|---|
| Meta relevance | 5 | Literally the named meta — first-mover perp tech on Robinhood Chain, unprompted 3rd-party confirmation |
| Team activity (code) | 2 | No GitHub found (`gh search repos/code` — zero hits) |
| Social presence (X) | 4 | Substantive, frequent, verified — but only 5 days old / 282 followers |
| Product substance | 5 | Real closed-form perps math, live invariant checks, credited design lineage — unusually deep for a fresh launch |
| Stage | 5 | ~$70k MC, 5-day-old account, week-old chain |
| Network fit | 3 | Override applied, not auto-full-marks — new/thin chain |
| Leader affiliation | 3 | Indirect only — tech lineage credited to Percolator/@toly, no confirmed direct Robinhood or Percolator link |

**Overall: ~3.9/5. Confidence: Emerging** (strong product signal, but contract unverified + no code repo + 5-day account age keep it short of Strong).


## 2026-07-14 — $BioLLM (auto-scouted via fomo alerts poll)

## BioLLM — External Candidate DD (re-verified 2026-07-15)

**Network correction:** NOT Robinhood Chain/Base perps. Confirmed Solana. Team's own tweet 2026-07-13 "Return to Solana." RPC metadata on-chain (name/symbol=BioLLM) matches CA exact. Same correction was found 2026-07-12 too — networkId=4663 tag wrong for this one.

**Activity gate (X):** @BioLLM_ verified, created 2026-03-10, 2722 followers. Last post 2026-07-13 20:14 UTC — ~1.5d ago. PASS (3-day window).

**Hard exclusion (6, current calibration):**
1. MC/stage — no passive figure seen this session. N/A.
2. Dev/team activity — GitHub repo (4R7I5T/BioLLM_Solana_dApp) stale since 2026-04-30 (~2.5mo). Dev's own latest GH push 2026-07-05, latest event (watch) 2026-07-10. But X channel active w/in window (IBM Credly badge post, "Return to Solana" post, both 2026-07-13). Not zero-activity-everywhere → PASS per loosened rule.
3. Team credibility — not anon, 4R7I5T public GH history predates token. PASS.
4. Contract red flags — verified live via Solana RPC today: mint authority null, freeze authority null, update authority null (fully renounced). Top holder 10.0% of supply (100M/999.95M) — owner field self-referential, can't classify wallet vs pool, flagged honest not assumed clean. 2nd holder 5.56%, separate PDA owner (consistent w/ AMM pool, matches prior PumpSwap ID). No honeypot markers. PASS w/ caveat.
5. Network — Solana, in-scope. PASS.
6. Social (X) — verified, active, real engagement incl. official @IBM account replying/retweeting 2026-07-13. PASS.

No hard FAIL. **Exclusion: PASS.**

**Fomo cross-check:** `opencli fomo thesis` on this CA → EMPTY_RESULT, no independent trader thesis beyond the @0xx_Hammy alert itself.

**Scoring:**
| Criterion | Score | Basis |
|---|---|---|
| Meta relevance | 4/5 | Bio-computing/neuron-AI, technical not narrative-only |
| Team activity (code) | 3/5 | Real dev, but token repo stale 2.5mo, CA↔repo link not cryptographically tied |
| Social presence (X) | 4/5 | Verified, active, real cross-account engagement |
| Product substance | 4/5 | Real Cortical Labs CL1 dependency, live BioLLM Studio product |
| Stage | 3/5 | 4mo-old account, not brand-new |
| Network fit | 5/5 | Solana, full marks |
| Leader affiliation | 3/5 | IBM engagement real (reply + Credly badge) but employee/badge-level, not a confirmed formal partnership — thesis claim "partnered with multi-million $ company" only partially corroborated |

**Overall ≈ 3.7/5. Confidence: Emerging.**


## 2026-07-14 — $HOODETF (auto-scouted via fomo alerts poll — FAILED exclusion criteria (soft/inconclusive), needs your own DD)

## HOODETF — EXTERNAL CANDIDATE MODE result

**Network correction:** listed as "Base perps" but CA resolves on BaseScan as unrelated EOA. Real chain = **Robinhood Chain** (chainId 4663, Arbitrum-Orbit L2, mainnet launched 2026-07-01). Confirmed via Blockscout (robinhoodchain.blockscout.com).

**Activity gate (X):** PASS. @Hood_ETF created 2026-07-09 (6d old), 32 tweets, last post 2026-07-14 16:26 — yesterday, within 3d window. Daily posts describe actual features (borrow/lend launch, fee-burn stats, FUD response), not price-only talk.

**Hard exclusion (6 criteria):**
1. Market cap/stage — N/A, no passive MC figure in any source checked.
2. Dev/team activity — PASS. No GitHub (normal per rules), but near-daily feature announcements (borrow/lend went live Jul 12, burn tracking updates).
3. Team credibility — anon team, no named backer, but real corroborated product substance (see below) → does not meet strict FAIL bar (needs anon+no-backer+no-signal, all three).
4. **Contract red flags — FAIL (soft).** Token contract unverified on Robinhood Chain Blockscout (`is_verified: false`). Can't confirm owner/mint functions absent. Holder data: 459 holders, top holder 20.2% of 1B supply (contract address, not confirmed LP/vault vs team-controlled), burn address holds 4.27%. No confirmed honeypot/scam indicator found — genuinely unverifiable, not proven bad.
5. Network — Robinhood Chain, not SOL/BNB/BASE. Override thesis: first-mover ETF-basket + collateral primitive natively built for a brand-new major-brand L2 launch (Uniswap/Lighter/1inch/Arcus live day-1) — concrete, not narrative-only.
6. Social presence — PASS, as above.

**Corroboration:**
- On-chain burn (42.66M tokens = 4.26% supply, verified via holder data) matches team's own Jul-14 tweet exactly — real signal of transparency/consistency.
- Independent press (U.Today, Protos) covering Robinhood Chain's scam wave (HOOD/Cashcat copycats) explicitly names **HoodETF as a separate, legitimate protocol** — not lumped with the copycats.
- fomo.family thesis thread: 3 different traders (Bitman, Kusco, 0xdetweiler) independently discussing real product features across 4 days (Jul 11-14), not single-source hype.

**Fomo cross-check:** multiple independent trader comments referencing actual shipped features (borrow/lend live, burn %), consistent with team's own claims.

Net: no confirmed-bad marker found (no impersonation, no proven honeypot, no mint abuse confirmed) — gap is purely contract-source-unverifiable + anon team, classic soft-FAIL per your standing calibration.


## 2026-07-14 — $SWOOD (auto-scouted via fomo alerts poll — FAILED exclusion criteria (soft/inconclusive), needs your own DD)

## SWOOD DD — token-scout EXTERNAL CANDIDATE MODE

**Contract check (Robinhood Chain, chainId 4663, Blockscout API):** contract = `AgentTokenV4`, standard Virtuals factory proxy — real launch pipeline, not bespoke scam bytecode. Supply 1B fixed. Holders: top5 = ~69% combined. Top holder (25%) = contract, likely protocol vault. #3 (14.7%) = Uniswap V2 LP, normal. **But #2 holder = plain EOA wallet holding ~19% of total supply** — real whale flag. Source not independently verified on this brand-new explorer (normal gap for 8-day-old chain, not itself proof of bad intent). No honeypot/mint-abuse found.

**X activity gate:** official acct `@sherwoodspot` ("Sherwood Exchange"), bio matches CA exact. Created 2026-07-07 (8 days old). 316 followers, 195 tweets, last post Jul 14 15:35 — 1 day old, inside 3-day window. PASS gate, but account itself very new.

**Thesis check — key finding:** fomo alert says "virtuals team 👁️" + trader hihi33 repeatedly claims "vote of confidence from virtuals team." Traced the actual tweet (2076247959298343201): Virtuals co-founder @everythingempty replying to a random tagged user with **"will check it out bb."** That's it. No endorsement, no collab, no integration. Thesis overstates this hard.

**Narrative context:** Robinhood Chain launched ~Jul 7-8, flooded w/ copycat "Sherwood Forest" wordplay tokens — found $SHR/$SHERWOOD (2 different CAs), unrelated $WOOD (@sherwoodagent, sherwood.sh, real GitHub, doing CoinGecko verification — NOT same project as SWOOD, don't confuse the two). SWOOD's own hook: "privacy RWA exchange," ZK compliance claims, 23 tokenized stocks integration, staking — real specific product claims, not meme-only. bruhcolli (fomo thesis, unverified trader claim): "Product works. Been using it all day."

**fomo cross-check:** trader lilbro down -29.7% on this position. hihi33 thesis-only, no filled PnL shown. No trader shows profit yet.

### Hard exclusion verdict
- MC/stage: passive-only, $160k-450k cited (stale) → N/A, no FAIL
- Dev/team activity: active X comms, real feature claims → PASS
- **Team credibility: FAIL** — fully anon, no doxxed founder, no confirmed backer (the one "backing" claim is a non-endorsement)
- Contract: checked, real Virtuals template, one EOA whale (~19%), not confirmed malicious
- Network: Robinhood Chain, not SOL/BNB/BASE — override thesis exists ($77M+ ecosystem volume per @virtuals_io Jul14) but weak
- Social (X): PASS gate but account only 8 days old

**Overall: FAIL on team-credibility criterion.** Severity: **soft** — anon team + no confirmed backer, but real product signal present (specific claimed function, active daily comms, legit factory contract), account just too new/unconfirmed rather than proven bad. No copycat/impersonation of a specific real entity (unlike $RVI/$BioLLM pattern) — SWOOD rides a narrative wordplay, doesn't claim to BE anything specific. This is the exact "unverifiable, not confirmed-bad" bucket the user's standing correction covers.

Scoring (if useful despite FAIL): Meta fit 5, Code activity 1 (no GitHub), Social 2 (new/small), Product substance 3, Stage 5 (very early), Network fit 2, Leader affiliation 1 (overstated, no real evidence). Overall ~2.7/5. Confidence: Speculative.


## 2026-07-14 — $INFERRA (auto-scouted via fomo alerts poll)

## $INFERRA — External Candidate DD

**Network correction:** Brief labeled this "robinhood (Base perps, networkId=4663)" — that's wrong. Direct RPC check confirms the CA is a genuine **Solana SPL token mint** (base58 address format, `getAccountInfo` returns a valid spl-token mint). Treating as **Solana**, not Base. The "robinhood/Base perps" label appears to be a fomo.family UI mislabel or metadata mixup, not evidence of anything malicious — no copycat pattern found tying INFERRA to Robinhood.

**What it actually is:** Inferra (@InferraTrade) is building a GPU-compute trading exchange — spot + futures markets for GPU-hours, positioning compute as a tradable commodity. Not meme-only: team is shipping a live marketplace ("Inferra Cloud" — real users renting real GPU compute per their own claims), a node client, and working toward a futures market pending an oracle partner (announced 2026-07-14).

### Fomo cross-check
`opencli fomo thesis` and `opencli fomo feed` both returned empty for this CA — no independent trader activity/thesis beyond the original alert. Consistent with the alert's own "no written thesis" placeholder text; no additional signal gained here.

### Hard exclusion criteria (6/6 PASS)
1. **MC/stage (passive)** — no current figure queried (per rule). Passively observed: a trader's tweet (2026-06-22) states they entered "at 500k" MC — stale, self-reported, not verified, flagged as such. N/A→early-stage-consistent, no FAIL.
2. **Dev/team activity** — no GitHub repo found (searched `inferra`/`InferraTrade` on GitHub, no match). Not a FAIL per skill rules — team is visibly active via near-daily X product updates (oracle integration, node client, marketplace launch) within the 3-day window.
3. **Team credibility** — not anonymous-with-nothing: backed/promoted independently by @EasyA_Kickstart, an established Solana launchpad ("top 5 launchpads on Solana," real ecosystem with multiple tracked launches). Trader claims founders are "doxxed" — unverified by me directly, but the Kickstart backing is real and checkable.
4. **Contract red flags** — verified via direct Solana RPC: `mintAuthority: null`, `freezeAuthority: null` (both renounced). Top holder holds 9.83% of supply (not extreme). One X user complained about "the 9% holder... destroying the project" (price-dump complaint, not a rug/honeypot marker) — noted as caution, not disqualifying.
5. **Network** — corrected to Solana (see above), in-scope, no override needed.
6. **Social presence (X)** — official @InferraTrade: created 2026-06-11, verified badge, 1,315 followers, 99 tweets, last post 2026-07-14 (yesterday). Well inside the 3-day window, real engagement (1-3k views/tweet, organic replies).

### Scoring (7 criteria, 1-5 each)
| Criterion | Score | Note |
|---|---|---|
| Meta relevance | 5 | Direct fit — AI-compute-exchange meta, part of an active Kickstart cluster ($CPX, $Auto also inference-adjacent) |
| Team activity (code) | 2 | No GitHub to verify; product claims unverified beyond team's own tweets |
| Social presence (X) | 4 | Active, verified, real engagement |
| Product substance | 4 | Live GPU marketplace + futures roadmap, specific real problem (compute price discovery) |
| Stage | 4 | Genuinely early — sub-1M MC claimed mid-June, pre-futures-launch as of now |
| Network fit | 5 | Solana, full marks |
| Leader affiliation | 4 | Real, checkable backing from EasyA Kickstart (launchpad actively promoting/quote-tweeting Inferra as of 2026-07-14) |

**Overall: 4.0/5. Confidence: Emerging** (real verifiable activity + clean contract + real backer, but no code verification and MC data is stale/self-reported).

## 2026-07-18 to 2026-07-19 — Robinhood Chain meta, multi-round token-scout session

- **Found via**: token-scout, Tier 1 + Tier 2 X lists, 3 rounds (initial default-limit scan 07-18, deep-history 500-tweet/list scan same day, fresh default-limit re-pull 07-19) plus bounded generic-search sweep and a targeted deeper recheck on 3 user-picked tokens.
- **Meta**: Robinhood Chain (RWA/tokenized-equities/AI-agent-finance meta) — confirmed real official EVM L2, Arbitrum Orbit, chain ID 4663, own Blockscout explorer.
- **Full per-token detail (30 records: PASS/FAIL-soft/FAIL-hard/skipped/out-of-scope) logged to `logs/fomo-candidates.jsonl`** as of this entry, tagged `"source":"manual-token-scout"` — see that file for the machine-readable ledger token-scout/deep-tech-scout now check first on any repeat mention (see `## LEDGER CHECK` in both skills, added 2026-07-19).
- **PASS**: $AUREON (`0xd293...527777`) — Financial Intelligence Layer for onchain AI agents, real GitHub SDK activity, clean contract. $BOWYER (`0xaF4C...098B4`) — AI-agent app-store platform, best-built project of the session, real active repo + live product; flagged MC -51% over ~15.5h as of 07-19 morning recheck.
- **FAIL (hard)**: $DARK (Dark Arena, `0xD1D4...E90Da`) — real live game, disqualified by ~61% combined holder concentration in 2 EOA wallets. $NVRNAP (`0x7B14...74A352`) — no official X account, single-commit stub repo, narrative-rides real company Harmonic AI with zero actual connection; own community self-identifies it as a pure degen-casino meme.
- **FAIL (soft)** (anon team / no code, otherwise clean-to-moderate contract signals — see ledger for full per-token reasoning): $VIM, $RDEX, $VLADAI, $AVEN, $CNPY, $TP, $QUEST, $CONVIK, $GRID, $WRKR, $VEX, $HPERP, $OUTLAW (official CA `0x1e80...9d463a`, confirmed directly from @OutlawProtocol's own tweets — their 35M-token team-lock claim independently verified on-chain), $SLVR, $POND, $WIRE (additional caution: Blockaid flagged this contract malicious 07-18, community disputes as false-positive, unresolved), $YAM.
- **SKIPPED_THRESHOLD** (>8K followers, DD not run): $HAN (26.2K), $PONS (11.8K), $CLAWBANK (13.5K), $KARMA (8.8K), $REPPO (28.4K), $AGENTOS (150.2K).
- **OUT_OF_SCOPE**: $VAULT (`4iCR...FBAGS`) — confirmed Solana/Bags-native, not Robinhood Chain, despite trader comparisons; ticker collision with the real RH-chain lookalike, $VAULTS (surfaced, never independently DD'd — `NOT_EVALUATED` in ledger).
- **UNRESOLVED_COPYCAT**: a second contract (`0xec51...f6ED8`) also calling itself OUTLAW/OutlawProtocol was initially misidentified as official during round-3 DD (717 holders, real CoinGecko listing) — corrected 07-19 when the user supplied the real CA directly. Not confirmed malicious, but distinct from and unconfirmed relative to the real project — flagged so it isn't reconflated in future scans.
- **Context**: user separately asked for deeper investment-lens DD on $BOWYER/$OUTLAW/$NVRNAP (see conversation) — this is what surfaced the OUTLAW CA correction and the BOWYER price-cooldown flag above. A new skill, `token-explain`, was created the same session to produce that narrative-explainer format on demand for user-named tokens going forward.

## 2026-07-19 — Robinhood Chain meta, round 4 (fresh Tier1+Tier2 pull, limit-200/list)

- **Found via**: token-scout, Tier 1 (6 lists) + Tier 2 (5 lists) X lists, all 11 pulled fresh at `--limit 200` (vs. default 50) to guarantee ≥1-day timeline coverage per user request — actual span confirmed 2-4 days per list (oldest tweet Jul 15, newest Jul 19). Cross-checked against the existing 56-record ledger before DD; only genuinely new tickers/CAs were sent to full DD (8 total), batched into 2 parallel subagents.
- **Full per-token detail (8 new records) appended to `logs/fomo-candidates.jsonl`**, tagged `"source":"manual-token-scout"` / `"manual-token-scout-external"`.
- **PASS**: $MachineFi (`0x1e2d...a7777`) — RWA+robotics project directly engaging @vladtenev, real npm package + active GitHub (208 commits) backing the claim, clean renounced contract. $WODE (`0xEcAC...0aB41`) — non-extractive launchpad routing trade fees into a compounding "Root Capital" vault, repeat-builder founder, clean contract. $UNITS (`0x028A...d974`) — SmartSentinels' pre-existing PoUW AI-labor token extending onto Robinhood Chain via Virtuals, corroborated Poolz Ventures backing, but **owner NOT renounced + blacklist function present** — real retained-owner risk despite PASS. $SQUEEZE (`0xf444...43da5`) — multi-chain (RH/SOL/Base) fair-launch launchpad, established dev account since 2023.
- **FAIL (hard)**: $WALLET (`0x0339...9E1b`) — no official X account anywhere; the "official Robinhood deployment" narrative's load-bearing technical claim (ERC-8056 RWA standard) was independently debunked by another poster in the same dataset (it's a standard OpenZeppelin ERC-20), plus a documented sybil/bot campaign inflating the narrative — treat the "official" framing as impersonation-adjacent marketing, not fact. $VMAP (`0xaf83...cc4a`) — official account unresolvable, an unrebutted "its honeypot" accusation in the source data, plus an allegation the operator previously scammed users on Solana.
- **FAIL (soft)**: $RPAY (`0xe4e2...9dab`) — non-KYC neobank/card token, anon team but one trader independently tested and confirmed the card works; flag: its own "no-questions-asked non-KYC" positioning is a genuine compliance-risk profile worth independent judgment separate from the token-scout criteria.
- **SKIPPED_THRESHOLD**: $STONKBROKER (official parent account @ClutchMarkets, 11.8K followers) — also resolves round-3's "Adam Fern followed CLUTCH" note: CLUTCH = ClutchMarkets, STONKBROKER's own studio account, not a separate project.
- **Noise pattern flagged (new)**: @cfm_sol posted near-identical "$TICKER ###k dyor `<CA>` okx wallet:`<link>`" writeups for STONKBROKER, UNITS, $BRODIE, $SQUEEZE, $CRED, $SLVR, and $Agamemnon all within a few hours same day — consistent with paid-shill/referral farming, not organic conviction. Weighed as an explicit caution on UNITS' and STONKBROKER's entries, not silently applied either direction. Distinct from the existing Moonshot-vote-bot noise pattern; worth tracking if it recurs across future scans.
- **Not chased (meme markers / thin signal, no full DD run)**: $BRODIE, $VLADDY, $WISHBONE, $SLIPPY, $HOODL, $PACKS — no stated product/utility beyond price-talk or pure culture-play framing, per FOMO PRE-FILTER.

## 2026-07-19 — Deep-tech-scout, meta-independent sweep (no PASS this round)

- **Found via**: deep-tech-scout's own SOURCING ORDER — fomo.family alerts checked (50 pulled, all meme/PnL price-talk, no utility signal per pre-filter, zero candidates carried forward) + a bounded 10-query X-search sweep (Latest-sort, technical-mechanism terms: on-chain spend authorization, agent-to-agent settlement, verifiable inference, autonomous agent wallet, ZK agent payments, biocomputing, BCI, neural data, robotics, scientific-compute DeSci). 6 candidates cleared the initial screen and went to full DD, batched into 2 parallel subagents.
- **Full per-token detail (6 records) appended to `logs/fomo-candidates.jsonl`**, tagged `"source":"manual-deep-tech-scout"`.
- **Result: no PASS this round** — this is a real outcome of this skill's stricter bar (both GitHub AND X activity mandatory, unfindable = disqualifying), not a process failure.
- **FAIL (soft)**: $CGPU/GpuCluster (`0xc0e1...1fcbe`) — real GPU-compute-for-AI-agents marketplace, genuine GitHub repo with a commit 2.5 days before check, but the contract can't be cleanly distinguished from 6+ same-named copycat deployments on Robinhood Chain and carries an 18/100 GeckoTerminal security score. $HUSDP/HoodUSDP — cites real EIP/protocol names (ERC-8004, ERC-4337, x402, FHE+ZK) unlike the earlier-debunked $WALLET, but has shipped nothing (no GitHub, no contract) and sits in a cluster of near-identical same-week "Hood"-narrative tokens riding Robinhood Chain's launch — meta-independence is weak.
- **FAIL (hard)**: $NIEFA (`0xE777...2Bba3`) — genuinely real open-source agent-orchestration runtime (GitHub: 54 stars, substantive commits), but both GitHub and X went completely silent ~8 weeks before this check — team gone dark, a dead lead regardless of the original tech's coherence. $CROWDBRAIN — independently confirmed Colosseum Grand Champion hackathon winner (robotics-DePIN teleoperation network) with real press corroboration, but has no GitHub org at all and its X account went quiet ~19 hours past the 3-day window — fails the mandatory activity gate on both counts despite the legitimate pedigree.
- **SKIPPED_THRESHOLD**: $Q402 (@QuackAI_AI, 177.1K followers, claims Animoca/Skyland VC/Kenetic backing) and $ARC/TheARCTERMINAL (126.6K followers, "ZKURT" verifiable-inference-receipts mechanism) — both already-established by follower count, contradicting this skill's undiscovered-project mandate regardless of tech quality.
- **Context**: same-day calibration carried over from the token-scout round earlier this session — HoodUSDP was investigated with explicit extra skepticism given the $WALLET impersonation lesson (fabricated ERC-8056 claim, sybil campaign); HoodUSDP's cited standards checked out as real/genuine by contrast, but the complete absence of shipped code kept it a soft FAIL rather than a pass.

## 2026-07-19 — $HOODED (HoodedCash), user-supplied EXTERNAL CANDIDATE MODE — PASS

- **Found via**: user directly supplied the CA (`0xD125f8F710B052B66Ae5Ef2113957C83D25a7777`) after it surfaced in passing during the deep-tech-scout round earlier today (named as a competing project in the $HUSDP entry, never independently DD'd until now). Identity confirmed: @hoodedcash's own bio cites this exact CA.
- **Verdict: PASS, overall 3.7/5, confidence Emerging** — unusually deep GitHub substance for a 3-day-old project (4 active repos, ~21 substantive commits, SDK shipped to npm same day), real ZK confidential-transfer architecture (Zether-lineage `ConfidentialToken`, Groth16-verified) plus x402 agent-payment settlement. Applying this session's $WALLET calibration lesson: every cited technical standard (x402, Zether, ElGamal/alt_bn128, Groth16) checked out as real and correctly used — no fabricated-standard pattern found.
- **Two unresolved cautions kept this from a clean pass**: (1) contract ownership NOT renounced — the owning "Portal" factory contract holds ~23.1% of supply itself; (2) an independent researcher filed a live, unresolved GitHub security issue (2026-07-18, working PoC, no team response yet) alleging the core `ConfidentialToken.withdraw()`/`confidentialTransfer()` path may not properly cross-check ZK proof signals against real balance state.
- **fomo.family cross-check**: empty (no data) — no independent trader corroboration available from that channel.
- Full detail logged to `logs/fomo-candidates.jsonl` (`HOODED`, `source: manual-token-scout-external`).

## 2026-07-19 — $HUSDP/HoodUSDP, user-supplied EXTERNAL CANDIDATE MODE recheck — still FAIL (soft)

- **Found via**: user directly asked for pre-launch DD on @HoodUSDP (same day as the original deep-tech-scout FAIL entry above). Ledger check hit the existing 14:01 UTC entry; ran a lighter recheck per the LEDGER CHECK protocol rather than a fresh pass, since it's same-day but the user re-asked directly.
- **Verdict unchanged: FAIL (soft), but evidence base strengthened against it** — overall dropped 2.0 → 1.7, confidence still Speculative. GitHub still unfindable, npm search now directly confirms zero SDK package exists despite the project tweeting "SDK compiled" same day. Direct site-bundle inspection (not just search) confirms no contract address, no repo link, no docs route anywhere on hoodusdp.com — the site is an empty SPA shell with only generic wallet-library constants in its JS bundle.
- **New direct contradiction found this recheck**: 2026-07-19 17:48 UTC tweet claims "Smart contracts on mainnet. Backend live on Robinhood Chain. SDK compiled." — a checkable, specific claim with zero supporting evidence anywhere (no address, no explorer link, no repo, no npm package). Ten days of daily posting building anticipation without ever posting a verifiable artifact is a stronger pattern than the original entry captured.
- **New follow-up surfaced**: second handle `x.com/UsdpBase` found embedded in the hoodusdp.com JS bundle — not independently DD'd, flag for follow-up if pursued further.
- Full detail logged to `logs/fomo-candidates.jsonl` (`HUSDP`, `source: manual-token-scout-external-recheck`).

## 2026-07-19 — $KYND, $ROBN, $RNODE, $MWM, user-supplied EXTERNAL CANDIDATE MODE (batch of 4)

- **Found via**: user directly supplied all 4 CAs, all confirmed on Robinhood Chain (chainId 4663). Ledger checked first for all four — no prior entries, fresh evaluation. Batched into a single subagent call per SOURCING ORDER's batching rule.
- **PASS**: $RNODE (`0xe915...23cA`) — policy-governed AI trading-agent protocol (LLM proposes/server clamps/contract enforces), verified+renounced+clean contract, most consistent multi-day build cadence of the four (Jul 15-19 daily), but its own advertised GitHub repo (github.com/robinode/robinode) returns 404 — a concrete unfulfilled "open-source" claim weighed against an otherwise strong profile. Network override solid: tokenized-RWA trading is genuinely chain-native to Robinhood Chain's actual use case.
- **FAIL (soft)**: $KYND (`0xFc8C...7777`) — rent-a-human agent-labor escrow (createJob/submitWork/approveWork, USDG-denominated, 5-day auto-release), specific non-generic mechanism and high-frequency unique content from a 1-day-old account, but anonymous team + unverified contract source + no GitHub + zero fomo corroboration. $ROBN (`0x692d...71D5`) — clean verified/renounced contract but pure narrative/lore product ("the missing i," a fictional AI haunting Robinhood's trading history) with zero functional mechanism; traders explicitly frame it as riding $FEBU's playbook. $MWM (`0x848f...16df`) — tied to a real credible named individual (@ckorhonen, not anonymous) and the only one of the four with genuine fomo.family trader corroboration (live trades + theses), but contract is the least verifiable of the four (unverified source, `owner()` call reverted rather than resolving), no dedicated project GitHub despite one being advertised, and the studio whose name is invoked (madewithmason.com) doesn't itself acknowledge the token anywhere.
- **Named comparisons surfaced, not independently DD'd — flagged for follow-up**: $FEBU (cited 7+ times in $ROBN's own X chatter as the direct template/bellwether — "the Truth Terminal of Robinhood... $febu went to 10m on base"); Orynth/@orynthlaunches (third-party launch/verification platform behind $MWM's listing, cited by traders as a trust signal); Isembard (isembard.com) — unrelated real company whose own unrelated product also happens to be named "MasonOS," naming-collision note only, not a lead.
- Full detail (4 records) logged to `logs/fomo-candidates.jsonl`, `source: manual-token-scout-external`.

## 2026-07-20 — $GOBOLT, user-supplied EXTERNAL CANDIDATE MODE

- **Found via**: user directly supplied the mint address (`BoLtr1cmfJ4n2GyCmjAnddbPNAPrwVzNFFoee1W2W4pF`, confirmed valid Solana SPL-Token mint). Ledger checked first — no prior entry, fresh evaluation.
- **Verdict: PASS (soft), overall 2.6/5, confidence Speculative** — cross-chain (Solana + Robinhood Chain) trading/launch-platform token: real live multi-feature product (token-launch tool, trading terminal, "AI Funds," bridge, copytrading/referral) shipped within ~2 weeks of account creation, mint + freeze authority both renounced. Anonymous team offset by genuine product substance per Criterion 3's carve-out.
- **Two unresolved gaps kept this from a clean pass**: (1) #1 holder sits at ~32-34% of supply and shifted ~2% in under a minute during the check — behavior consistent with an active pool/bonding-curve vault, but its owning authority account returned no on-chain data, so pool-vs-wallet could not be confirmed either way; (2) #2 holder's exact balance (95,513,361 tokens) matches the project's own tweeted Streamflow lock claim — a genuine positive corroboration, not a red flag.
- **fomo.family cross-check**: empty (feed + thesis) — expected for a token only hours to a day old, but means zero independent trader corroboration available.
- **Named follow-up surfaced**: $LOBBY/The Lobby (`@theLobbySolana`) — older, more-followed (6.1K vs GOBOLT's 113), independently-tokened P2E project whose own bio states GoBolt is its trading-app integration. Not independently DD'd, flag for follow-up.
- Full detail logged to `logs/fomo-candidates.jsonl` (`GOBOLT`, `source: manual-token-scout-external`).

## 2026-07-20 — Robinhood Chain meta, round 5 (token-scout, Tier1+Tier2 pull + bounded search sweep)

- **Found via**: token-scout SOURCING ORDER — all 11 Tier1+Tier2 lists pulled fresh at default limit (50/list): Utility(23), My crypto favorites, AI Alpha, Utility(8), Early to utility, On-Chain Alpha (Tier 1); alpha, memecoins alpha, real, utility KOLs, Fomoapp (Tier 2). 70 Robinhood-meta-relevant tweets surfaced across all 11. Bounded generic-search sweep run per protocol (`"Robinhood Chain token sale live"`, `"Robinhood Chain auction live"`) — surfaced $VISTA as an additional lead not present in the list pull. Ledger checked before full DD; known tickers (KARMA — established/SKIPPED_THRESHOLD, NVRNAP — hard FAIL/confirmed degen-casino) cited from prior verdicts, not re-run. 6 candidates went to full DD/recheck, batched into 2 parallel subagents (3 fresh + 1 fresh/1 recheck split).
- **Full per-token detail appended to `logs/fomo-candidates.jsonl`**, tagged `manual-token-scout-external` / `manual-token-scout-external-recheck`.
- **PASS**: $PHOOD/PrivacyHood (`0x26c4...6cdf`) — shielded-pool + stealth-address privacy protocol, officially name-credited in Virtuals Protocol's own public weekly recap (real third-party corroboration, not just trader hype), 1,304 holders with healthy spread; gap: owner is a live unrenounced EOA retaining blacklist capability. $WOOD/Sherwood Protocol (`0xF8BC...5f92b`) — strongest candidate this round: agentic-fund coordination protocol, doxxed cofounders with verifiable ties to Moonwell/Mamo/Reppo, named advisor is Moonwell's own founder (ex-Coinbase), 466 real GitHub commits since May, ownership confirmed renounced, on-chain vesting nearly exactly matches the team's own stated 15% lock; gaps: fomo.family shows zero activity despite a "verified on fomo" claim, one unresolved user complaint, thin on-chain liquidity (team says spot trading routes through Arcus instead).
- **FAIL (soft)**: $RPERPS (`0x3dd0...8C30F`) — official account confirmed, but the entire sourcing thesis (veRPERP lock-to-earn + 25% buyback) does not exist in the token's own verified contract, which is a generic Uniswap-V3 fair-launch template with zero lock/vote/buyback logic; the "proof" tx cited links to a separate unverified, undecoded contract. $VISTA/RobinvistaApp (`0xC359...1C0de`) — the repeat-builder thesis ("same dev built Ethervista to $70M, now built this") is not just unverified but actively disputed: an Ethervista-aligned account (@EulerFoundry) publicly called it "not affiliated... strong indications this is a fake project designed to deceive investors," while another account frames it more accurately as a fork/clone of Ethervista's mechanics rather than the same team. $RDEX (`0x1569...c77777`) recheck, 2 days after initial soft-FAIL — verdict unchanged (anon team, zero code trail still), but the viral "AI agents MCP" summary traced back to a genuine first-party product post (real MCP server release + RWA P2P listing + Auto Safety Net + mobile app in progress) — a real, sustained 5-day shipping cadence that strengthens rather than weakens the *soft* classification per the $AssetH/$HOODETF precedent, without flipping the verdict itself.
- **Already known, cited not re-run**: $KARMA (SKIPPED_THRESHOLD — established, 8,830 followers) and $NVRNAP (hard FAIL — confirmed self-identified "pure degen casino" riding a borrowed Harmonic AI narrative) both resurfaced in this pull; prior verdicts stand.
- **Named comparisons/follow-ups surfaced this round, not independently DD'd** — flagged per standing correction: $HPERP (competing perp-DEX positioned against RPERP), $HOODI (`0xDeE9...78393`, narrative-copycat of WOOD), $MISSION/$ALPS/$WRKR/$VIM/$MONVERA/$UNITS/$HYP (named in Virtuals' own weekly recap alongside PHOOD), Stonkbrokers (@ClutchMarkets, Robinhood hackathon winner per aixbt_agent), $PONS (dominant RH launchpad, attributed $6.2M daily volume/6.7K holders claim), $MLY/Mintly (AI-agent DeFi yield on Origin Protocol, attributed $40M TVL/$38M-raised claim), Rialto (RWA stock-swap API infra RobinVista said they're integrating), @arcus_xyz (spot/perps DEX) and @gomintly (agentic DeFi savings) — both single-mention in a third-party "watchlist" tweet, thin signal, not full-DD'd this round.
- **Not chased (meme markers, no full DD)**: $HODL/"$2" (Two Wolves narrative revival), $Hood_Inu/$HOOD (SHIB-copycat dog coin), $SLIPPY (self-labeled "Lions Meme call"), $Cashcat/$Juggernaut/$Wishbone/$Hoodrat (pure price-talk meme leaderboard chatter) — no stated product/utility beyond price-talk or culture-play framing, per FOMO PRE-FILTER.
- Full detail logged to `logs/fomo-candidates.jsonl` (6 records this round).

## 2026-07-20 — Robinhood Chain meta, round 6 (token-scout, Tier1+Tier2 pull, ≥1-day timeline coverage enforced, first round with the new PRODUCT-FUNCTIONALITY CHECK)

- **Found via**: all 11 Tier1+Tier2 lists pulled fresh; limit raised per-list (200, one list to 350) specifically to guarantee ≥24h of timeline coverage per user's explicit request this round — verified empirically per list (range: 1 day 15h to 117 days actual span; the one list initially short of 24h was re-pulled at a higher limit until it cleared the bar). 175 ticker/CA-bearing Robinhood-relevant tweets surfaced, 45 unique CAs. Ledger-checked before DD; VECTA/VAULT/AXON excluded as false-positive meta matches (real Solana tokens co-mentioned by a cross-chain degen poster, not actually Robinhood Chain projects). $PONS skipped at the follower-threshold pre-filter stage (13,436 followers, established) before spending on full DD. 7 candidates went to full DD/recheck, batched into 2 parallel subagents (4 fresh + 3 mixed fresh/recheck), both explicitly instructed to run the new mandatory PRODUCT-FUNCTIONALITY CHECK (reactive X-complaint search + proactive chrome-devtools live-session check) alongside the standard checklist.
- **Full per-token detail appended to `logs/fomo-candidates.jsonl`** (7 records), tagged `manual-token-scout-external` / `manual-token-scout-external-recheck`.
- **PASS**: $HPERP (`0x2b10...03AFA`) recheck — flipped from a prior soft-FAIL after a real GitHub org surfaced (frequent commits, a genuine third-party security audit with remediated findings) and the newly-announced "HoodPerp Spot" tokenized-stock swap feature was confirmed genuinely live via real browser session, not vaporware — one confirmed reproducible backend bug (trade-history endpoint 400s) kept it from a cleaner pass. $QUIVER (`0x364D...C57777`) — the specific stake-for-WETH-yield claim that sourced this candidate is confirmed real and live (real TVL, real reward stream), but the "first CDP lending protocol" headline framing is premature: only 2 of 24 listed collateral markets are actually operating, core lending product is a stated pre-launch alpha. $AUREON (`0xd293...527777`) recheck, verdict held — but surfaces a material new fact: the live rebalancing app is currently gated to team-only access, so the actual product can't be independently tested by an outside user right now. $FLETCHER (`0x5f18...67f716`) — strongest product-substance evidence of the round: a genuinely live, actively-used RWA card-gacha platform with real pack-pull transaction history and an honest self-disclosed beta-instability notice, tied to the independently-verified-real Collector Crypt platform, offset by non-renounced ownership with blacklist capability and higher (14%+) holder concentration than the round's other candidates.
- **FAIL (soft)**: $MV/MerryVault (`0xa01E...45B20`) — bond-backed-liquidity mechanism confirmed real via a live browser session making genuine on-chain calls with zero fabricated numbers (refreshingly honest, showing TVL/bonds at zero rather than faking activity), but the contract itself is unverified so mint/blacklist/owner can't be confirmed — a real data gap, not a red flag. $YAM (`0x7F3A...06BB3B7c`) recheck, verdict held — but the Feast buyback/burn/rebase mechanism is now confirmed as real, deployed, non-custodial code (read the full verified source directly), materially stronger than the original evaluation; anon team/no GitHub/no backer remains the load-bearing gap.
- **FAIL (hard)**: $SLVR (`0x7912...9aD9`) — "first mining protocol" branding over what direct site inspection shows is actually a Mines-style ETH wagering minigame; mint authority NOT renounced with ~90x further dilution technically possible, claimed 75% burn contradicted by on-chain math (44.45% actual), and independently corroborated by two separate third-party accounts describing the exact same dilution dynamic the on-chain data shows ("OHM part 2" comparison to Olympus DAO's known hyperinflation collapse).
- **Skipped, follower threshold**: $PONS (@ponsdotfamily, 13,436 followers) — established, no full DD run, noted for the user's own manual look if wanted.
- **Named comparisons/follow-ups surfaced, not independently DD'd**: $ARROW, $INDEX (cited as QUIVER-adjacent projects that "reached $10M+ market caps" per trader claim), $CARDS (Collector Crypt's own token, attributed ~$40-50M mcap claim), $READY (competing card-RWA project, attributed ~$8M mcap claim), $STURNA (`0x7853...668fe1`, an autonomous-AI-agent private-markets desk on Robinhood Chain via @ponsdotfamily, surfaced incidentally during SLVR research) — none independently DD'd this round.
- **Process note**: this is the first round run under the newly-added PRODUCT-FUNCTIONALITY CHECK (see feedback-log.md 2026-07-20 entry / token-scout SKILL.md 3b-3c) — it directly drove the $HPERP recheck upgrade (confirmed the Spot feature genuinely works) and surfaced real, load-bearing findings on $MV (zero real usage despite honest UI) and $AUREON (product is team-gated, not publicly testable) that the standard checklist alone would not have caught.
- Full detail logged to `logs/fomo-candidates.jsonl` (7 records this round).

