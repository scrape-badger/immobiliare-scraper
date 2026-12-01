"""Search rentals by area ID with the ScrapeBadger Immobiliare.it Scraper API.

The same search scoped by the area IDs from autocomplete, here the city of Rome. IDs are
exact, so prefer them over a place name when several places share it.

Run:  SCRAPEBADGER_API_KEY=your_key python examples/python/search-rent.py
Docs: https://docs.scrapebadger.com/api-reference/endpoint/immobiliare/search
"""

import json
import os

import requests

API_KEY = os.environ["SCRAPEBADGER_API_KEY"]

response = requests.get(
    "https://scrapebadger.com/v1/immobiliare/search",
    headers={"X-API-Key": API_KEY},
    params={
        "market": "it",
        "region_id": "laz",
        "province_id": "RM",
        "city_id": "6737",
        "contract": "rent",
    },
    timeout=120,
)
response.raise_for_status()
print(json.dumps(response.json(), indent=2, ensure_ascii=False))
