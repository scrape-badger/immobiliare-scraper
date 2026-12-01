// Search rentals by area ID with the ScrapeBadger Immobiliare.it Scraper API.
//
// The same search scoped by the area IDs from autocomplete, here the city of Rome. IDs
// are exact, so prefer them over a place name when several places share it.
//
// Run:  SCRAPEBADGER_API_KEY=your_key node examples/nodejs/search-rent.mjs  (Node.js 18+)
// Docs: https://docs.scrapebadger.com/api-reference/endpoint/immobiliare/search

const params = new URLSearchParams({
  market: 'it',
  region_id: 'laz',
  province_id: 'RM',
  city_id: '6737',
  contract: 'rent',
});

const response = await fetch(`https://scrapebadger.com/v1/immobiliare/search?${params}`, {
  headers: { 'X-API-Key': process.env.SCRAPEBADGER_API_KEY },
  signal: AbortSignal.timeout(120000),
});
if (!response.ok) {
  throw new Error(`HTTP ${response.status}: ${await response.text()}`);
}
console.log(JSON.stringify(await response.json(), null, 2));
