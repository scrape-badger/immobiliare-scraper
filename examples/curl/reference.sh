#!/usr/bin/env bash
# List filter values with the ScrapeBadger Immobiliare.it Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/reference.sh

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/immobiliare/reference" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY"
