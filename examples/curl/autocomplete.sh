#!/usr/bin/env bash
# Resolve a place to area IDs with the ScrapeBadger Immobiliare.it Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/autocomplete.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/immobiliare/autocomplete

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/immobiliare/autocomplete" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'query=Milano' \
  --data-urlencode 'market=it'
