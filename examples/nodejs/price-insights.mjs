// Get price per square metre history with the ScrapeBadger Immobiliare.it Scraper API.
//
// Returns one €/m² value a month for the area. This example covers the province of
// Milan, from 2018 to the latest month.
//
// Run:  SCRAPEBADGER_API_KEY=your_key node examples/nodejs/price-insights.mjs  (Node.js 18+)
// Docs: https://docs.scrapebadger.com/api-reference/endpoint/immobiliare/price-insights

const params = new URLSearchParams({
  market: 'it',
  region_id: 'lom',
  province_id: 'MI',
  contract: 'sale',
});

const response = await fetch(`https://scrapebadger.com/v1/immobiliare/market-insights/prices?${params}`, {
  headers: { 'X-API-Key': process.env.SCRAPEBADGER_API_KEY },
  signal: AbortSignal.timeout(120000),
});
if (!response.ok) {
  throw new Error(`HTTP ${response.status}: ${await response.text()}`);
}
console.log(JSON.stringify(await response.json(), null, 2));
