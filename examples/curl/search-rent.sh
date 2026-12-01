#!/usr/bin/env bash
# Search rentals by area ID with the ScrapeBadger Immobiliare.it Scraper API.
# The same search scoped by the area IDs from autocomplete, here the city of Rome. IDs
# are exact, so prefer them over a place name when several places share it.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/search-rent.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/immobiliare/search

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/immobiliare/search" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'market=it' \
  --data-urlencode 'region_id=laz' \
  --data-urlencode 'province_id=RM' \
  --data-urlencode 'city_id=6737' \
  --data-urlencode 'contract=rent'
