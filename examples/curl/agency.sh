#!/usr/bin/env bash
# Get an agency profile with the ScrapeBadger Immobiliare.it Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/agency.sh

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/immobiliare/agencies/200835" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'market=it'
