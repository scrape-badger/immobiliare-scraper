"""Get listing details with the ScrapeBadger Immobiliare.it Scraper API.

Run:  SCRAPEBADGER_API_KEY=your_key python examples/python/listing.py
"""

import json
import os

import requests

API_KEY = os.environ["SCRAPEBADGER_API_KEY"]

listing_id = "134047753"

response = requests.get(
    f"https://scrapebadger.com/v1/immobiliare/listings/{listing_id}",
    headers={"X-API-Key": API_KEY},
    params={
        "market": "it",
    },
    timeout=120,
)
response.raise_for_status()
print(json.dumps(response.json(), indent=2, ensure_ascii=False))
