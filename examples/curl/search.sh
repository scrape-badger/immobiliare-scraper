#!/usr/bin/env bash
# Search listings with the ScrapeBadger Immobiliare.it Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/search.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/immobiliare/search

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/immobiliare/search" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'location=Milano' \
  --data-urlencode 'market=it' \
  --data-urlencode 'contract=sale'
