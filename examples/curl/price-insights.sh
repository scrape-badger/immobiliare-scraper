#!/usr/bin/env bash
# Get price per square metre history with the ScrapeBadger Immobiliare.it Scraper API.
# Returns one €/m² value a month for the area. This example covers the province of
# Milan, from 2018 to the latest month.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/price-insights.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/immobiliare/price-insights

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/immobiliare/market-insights/prices" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'market=it' \
  --data-urlencode 'region_id=lom' \
  --data-urlencode 'province_id=MI' \
  --data-urlencode 'contract=sale'
