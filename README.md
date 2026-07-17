# Markets Terminal

A free, self-hosted, Bloomberg-style markets terminal.
Quotes, financials, news, SEC filings, policy events, BTC + crypto, a portfolio desk, a macro dashboard, multi-chart grids, side-by-side company compares, financial planning tools, and an AI copilot — all in one window. No broker account, no API keys required, no Chrome pop-ups.

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
[![Python 3.9+](https://img.shields.io/badge/Python-3.9+-blue.svg)](https://www.python.org/downloads/)
[![No dependencies](https://img.shields.io/badge/dependencies-stdlib%20only-brightgreen.svg)](markets_data_api.py)
[![Platform: macOS · Linux · Windows](https://img.shields.io/badge/platform-macOS%20·%20Linux%20·%20Windows-lightgrey.svg)]()

> **Version 3** · **Created by Oscar Zarraga Perez** · Released under the MIT License.

---

## What is this?

A single-file Python backend (~11,300 lines, **standard library only**) plus a set of static HTML pages that together render a real-time markets desk in your browser. It boots a local HTTP server on port 8787, aggregates data from 30+ public sources, and serves it as a tabbed terminal — every external link (SEC filing, press release, news article) opens as a new tab *inside* the terminal, never in a browser pop-up.

| Tab | What's inside |
|---|---|
| **Markets** | Watchlist, indices, FX, crypto, full equity desk (quote · income · balance · cash flow · earnings · news · press releases · profile · SEC filings) |
| **Portfolio** | Paper-trading desk — equities, crypto, and cash; cost basis, unrealized/realized P&L, allocation |
| **Macro** | Rates (3M · 5Y · 10Y), commodities (gold · oil), credit (HYG/LQD), the dollar, and the economic calendar |
| **Charts** | Multi-chart grid — side-by-side price charts across symbols and timeframes |
| **Compare** | Side-by-side company deep dive across fundamentals and metrics |
| **Planning** | Financial planning — retirement, withdrawal, 401(k), and debt projections with outcome ranges |
| **AI** | Chat · summarize · screen — an AI copilot powered by Google Gemini (server-side, key never touches the browser) |
| **Watchlist Feed** | Per-ticker news / press / filings / earnings aggregator |
| **Policy Watch** | Federal Register, SEC / CFTC / Fed / Treasury press, congressional hearings, BTC + ETH ETF flows, ECB / BoE — curated regulatory + macro sources |
| **Bitcoin Intel** | BTC price + market cap + dominance, fear & greed, mempool, hash rate, treasury baskets |

Click any SEC filing, press release, or news article — it opens as a new tab **inside the terminal**, not in Chrome. There's no Electron, no `pip install`, no build step.

---

## Quick start

### macOS

```bash
./start_mac_linux.command
```

Right-click → Open the first time (Gatekeeper). The script silently launches the server in the background and auto-closes the Terminal window once the browser is up.

### Windows

Double-click `start_windows.vbs` (recommended — no console window).
Or `start_windows.bat` (delegates to the same launcher).

### Any shell

```bash
python3 markets_data_api.py --port 8787
```

Open <http://127.0.0.1:8787/> and you're done.

> **Requires:** Python 3.9+. No `pip install` needed — everything runs on the standard library.

---

## Features

### Free out of the box
The whole terminal works with **zero configuration**. It pulls from 30+ free, no-key data sources:

> Yahoo Finance · Stooq · CoinGecko · Binance · MarketWatch · CNBC · frankfurter.app · SEC EDGAR · Nasdaq calendar · Federal Register · Fed / SEC / CFTC / Treasury RSS · Senate Banking + Ag · House FinSvcs + Ag · ECB · Bank of England · Farside · Finviz · StockAnalysis · mempool.space · alternative.me · Google News · MarketWatch RSS

### Add free-tier keys for more depth (optional)
Drop your free-tier keys into `keys.json` to unlock deeper fundamentals, a richer fallback chain, and the AI copilot:

| Provider | Free tier | What it adds |
|---|---|---|
| **Finnhub** | 60 req/min | Real-time quotes, deep metrics, earnings history |
| **Financial Modeling Prep** | 250 req/day | Ratios TTM, wider equity universe, ADR coverage |
| **Twelve Data** | 8/min · 800/day | Index batch (`:INDX`), FX (`EUR/USD`), extended statistics |
| **Alpha Vantage** | 5/min · 500/day | Company OVERVIEW (sector, industry, fundamentals) |
| **Google Gemini** | free tier | Powers the AI tab (chat, summarize, screen). Key stays server-side |

Keys are auto-reloaded within 2 seconds of editing `keys.json` — no server restart needed. `keys.json` is listed in `.gitignore`, so it never reaches a public repo. Copy `keys.json.example` to `keys.json` and paste your keys to get started.

---

## Warm-start memory

The terminal keeps memory across restarts so it never opens cold:

- **Server side** — the API cache is pickled to `.terminal_cache.pkl` every 5 minutes and on `Ctrl+C` shutdown, then restored at startup. SEC company-facts, Yahoo summaries, charts, and recent quotes survive restarts.
- **Client side** — the last symbol, quote, and a trimmed summary are snapshot to `localStorage` and re-painted in under 100 ms on the next open, before any network request fires.

Both cache files are gitignored.

---

## Documentation

- **SETUP.pdf** — install & quick-start guide (macOS · Linux · Windows).
- **Terminal Architecture.pdf** — architecture, every data source, the unified price resolver, the in-app tab proxy, reliability layers, and file structure.
- **Markets Terminal.pdf** — visual overview of the terminal.
- **CHANGELOG.md** / **FEATURES.md** — full build history and feature list.

---

## License & attribution

Released under the MIT License. Copyright © 2026 Oscar Zarraga Perez. Free / public data sources retain their own copyrights; this terminal does not redistribute their data — it only fetches and displays it on the user's behalf. **Not investment advice.**
