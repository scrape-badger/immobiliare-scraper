#!/usr/bin/env bash
# Get listing details with the ScrapeBadger Immobiliare.it Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/listing.sh

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/immobiliare/listings/134047753" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'market=it'
