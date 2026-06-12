# Jenner compatibility bundles

This folder was added by a pull request from the
[Jenner](https://jenneranalytics.com) project. Jenner is a SAS-compatible
engine: it runs SAS code and supports more than 200 SAS procedures. Each
`tNNN_*` bundle here was built from SAS code already in this repository, so
you can watch your own Enterprise Miner score code run on Jenner and produce
predicted sale prices end to end.

## What's in here

```
jenner-check/
├── README.md                       # this file
├── run_jenner.sh                   # mac/linux runner (bash + curl)
├── run_jenner.bat                  # windows runner
├── run_jenner.sas                  # run a bundle through a local SAS install
├── t001_reg_score_sale_price/      # Reg/EMPUBLISHSCORE.sas: regression -> P_Sale_Price
├── t002_neural_score_rank_top20/   # Score/OPTIMIZEDCODE.sas: neural net -> price -> rank bucket
└── t003_stat_metadata_roles/       # Stat/CDELTA_TRAIN.sas: StatExplore variable-role rule
```

Each bundle contains:

```
tNNN_*/
├── script.sas      # the SAS under test, built from your code
├── autoexec.sas    # options + any setup the script needs
├── expected.json   # the stable fields Jenner produced on a passing run
├── expected/       # human-readable snapshot: log.txt, output.txt, files.md
└── meta.json       # which source file it came from, and what was adapted
```

## How to run it

From inside `jenner-check/`, against the hosted API (no install — just bash
and curl):

```bash
cd jenner-check
./run_jenner.sh --all          # run every bundle
./run_jenner.sh t002_neural_score_rank_top20   # run one
```

The runner concatenates `autoexec.sas` + `script.sas`, submits them to
`https://api.jenneranalytics.com/v1/run`, prints the log and listing, and
checks the result against `expected.json`.

You can also paste any `script.sas` into the collaborative workspace at
[jenneranalytics.com](https://jenneranalytics.com) and run it there, or run
it through your own SAS installation with `run_jenner.sas`.

## A note on the data

The score code reads house attributes that originally came from the
project's data sources. Each bundle ships a small candidate-property table
(inline `datalines`) that stands in for the broker's 100-home list, so the
models run without any external files. The model coefficients, network
weights, and selection rules are your project's, unchanged.

## Don't want future PRs from us?

Reply to the pull request with `no-more-prs` (case-insensitive) anywhere in a
comment, or open an issue titled `jenner-check: opt out`.

## About Jenner

Jenner runs SAS code with support for 200+ procedures, works with Anthropic
Claude Code AI in a collaborative workspace, and is available for Mac on the
Apple App Store and by license for Windows and Linux. Full context is at
[jenneranalytics.com](https://jenneranalytics.com).
