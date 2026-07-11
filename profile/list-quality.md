# X List Signal-Quality Tiers

Status: measured 2026-07-11, via ticker/CA/keyword-density check across all
15 lists' most recent ~60-70 tweets each. Re-measure when a scan's results
feel off, or on explicit user request — not on every run, that defeats the
cost-saving purpose of this file.

Metric used: % of tweets containing a `$TICKER`, `0x...`/`solana:...`
address, `github.com` link, `CA:`, or the words "utility"/"product launch".
Directional signal-density proxy, not a quality judgment — long-form DD
without an explicit ticker undercounts here.

## Tier 1 — pull by default on every scan
| List | ID | Signal % |
|---|---|---|
| Utility (23-member) | 2019679716480012580 | 53% |
| My crypto favorites | 2054741277653000475 | 45% |
| AI Alpha | 2056135413748638013 | 44% |
| Utility (8-member) | 2016820062007808210 | 42% |
| Early to utility | 1959133085657964974 | 32% |
| On-Chain Alpha | 2020496732098904199 | 30% |

## Tier 2 — pull on explicit "broad scan" request
| List | ID | Signal % |
|---|---|---|
| alpha | 2012332303326806494 | 28% |
| memecoins alpha | 1983185614947356963 | 25% |
| real | 2060329408817512888 | 24% |
| utility KOLs | 1965332314973499842 | 22% |
| Fomoapp | 2023364399990526231 | 21% |

## Tier 3 — pull only if user explicitly says "check everything"
| List | ID | Signal % |
|---|---|---|
| High quality | 1994006229795131682 | 18% |
| goat list | 2055756101581504938 | 18% |

## Usage rule
token-scout and meta-scan default to Tier 1 only. State which tier was
used in scan output so the user can see coverage, same as the existing
"state which lists were checked/skipped" requirement.
