// Get an agency profile with the ScrapeBadger Immobiliare.it Scraper API.
//
// Run:  SCRAPEBADGER_API_KEY=your_key node examples/nodejs/agency.mjs  (Node.js 18+)

const agencyId = '200835';
const params = new URLSearchParams({
  market: 'it',
});

const response = await fetch(`https://scrapebadger.com/v1/immobiliare/agencies/${encodeURIComponent(agencyId)}?${params}`, {
  headers: { 'X-API-Key': process.env.SCRAPEBADGER_API_KEY },
  signal: AbortSignal.timeout(120000),
});
if (!response.ok) {
  throw new Error(`HTTP ${response.status}: ${await response.text()}`);
}
console.log(JSON.stringify(await response.json(), null, 2));
