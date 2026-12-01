"""Get price per square metre history with the ScrapeBadger Immobiliare.it Scraper API.

Returns one €/m² value a month for the area. This example covers the province of Milan,
from 2018 to the latest month.

Run:  SCRAPEBADGER_API_KEY=your_key python examples/python/price-insights.py
Docs: https://docs.scrapebadger.com/api-reference/endpoint/immobiliare/price-insights
"""

import json
import os

import requests

API_KEY = os.environ["SCRAPEBADGER_API_KEY"]

response = requests.get(
    "https://scrapebadger.com/v1/immobiliare/market-insights/prices",
    headers={"X-API-Key": API_KEY},
    params={
        "market": "it",
        "region_id": "lom",
        "province_id": "MI",
        "contract": "sale",
    },
    timeout=120,
)
response.raise_for_status()
print(json.dumps(response.json(), indent=2, ensure_ascii=False))
