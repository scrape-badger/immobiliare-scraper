"""Get an agency's listings with the ScrapeBadger Immobiliare.it Scraper API.

Run:  SCRAPEBADGER_API_KEY=your_key python examples/python/agency-listings.py
"""

import json
import os

import requests

API_KEY = os.environ["SCRAPEBADGER_API_KEY"]

agency_id = "200835"

response = requests.get(
    f"https://scrapebadger.com/v1/immobiliare/agencies/{agency_id}/listings",
    headers={"X-API-Key": API_KEY},
    params={
        "market": "it",
        "contract": "sale",
    },
    timeout=120,
)
response.raise_for_status()
print(json.dumps(response.json(), indent=2, ensure_ascii=False))
