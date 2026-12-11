# New Restaurant Openings Scraper: NYC and Chicago Restaurant Leads

[![Apify Actor](https://img.shields.io/badge/Apify-Actor-blue?logo=apify)](https://apify.com/Turboextract/new-restaurant-openings)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Pricing](https://img.shields.io/badge/pricing-%240.002%20per%20restaurant-brightgreen)](#pricing)

**Find new restaurants before or as they open in New York City and Chicago.** Name, address, phone number (NYC), cuisine or facility type, first health inspection date, result, risk level and map point, straight from the official health inspection records. No API key.

In the 30 days to 11 December, 202 new food businesses in NYC and 133 in Chicago had their first permit inspection. Some NYC places are inspected before they even start operating: the earliest possible lead.

**Try it now →** [apify.com/Turboextract/new-restaurant-openings](https://apify.com/Turboextract/new-restaurant-openings)

---

## Why this exists

- New York City and Chicago publish every health inspection, but new restaurants are buried among millions of routine inspection rows.
- NYC repeats each restaurant once per violation, so one opening shows up as many rows.
- The first permit inspection is the earliest public signal that a restaurant is opening, sometimes before it serves anyone.
- Distributors, POS sellers and insurers want this week's new restaurants with address and phone in one sheet.

---

## Who this is for

- **Food and beverage distributors** and wholesalers
- **POS, payments and delivery platforms** signing new venues
- **Commercial insurance and equipment leasing** reps
- **Linen, pest control, cleaning, grease trap and waste** services
- **Marketing agencies** offering launch campaigns

---

## What you get

```json
{
  "name": "FILOMENA'S CAFE & MARKET",
  "city": "New York",
  "area": "Queens",
  "address": "69-02 QUEENS BOULEVARD",
  "zip": "11377",
  "phone": "(646) 773-4736",
  "cuisineOrType": "Sandwiches",
  "stage": "Opening (pre-permit, operational)",
  "firstInspectionDate": "2026-12-08",
  "inspectionResult": "Grade N",
  "riskLevel": null,
  "latitude": 40.740226998308,
  "longitude": -73.895677662033,
  "sourceId": "50186393",
  "source": "NYC DOHMH restaurant inspections"
}
```

---

## How it works

```mermaid
flowchart LR
    A[Cities, days and filters] --> B[NYC pre-permit inspections]
    A --> C[Chicago new license inspections]
    B --> D[One row per restaurant, newest first]
    C --> D
```

---

## Quick start

1. Click **Try for free**.
2. Pick **Cities** and set **Opened within days**, like 30.
3. Add **Cuisines or facility types**, like `pizza` or `coffee`, or **Areas**, like `Brooklyn` or `60614`.
4. Click **Start**, then export to CSV, JSON, Excel or Google Sheets.

### API

```bash
curl -X POST "https://api.apify.com/v2/acts/Turboextract~new-restaurant-openings/run-sync-get-dataset-items?token=YOUR_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"cities": ["nyc"], "openedWithinDays": 14, "areas": ["Brooklyn"], "maxResults": 500}'
```

### Python

```python
from apify_client import ApifyClient

client = ApifyClient("YOUR_TOKEN")
run = client.actor("Turboextract/new-restaurant-openings").call(run_input={"openedWithinDays": 7})
for row in client.dataset(run["defaultDatasetId"]).iterate_items():
    print(row["name"], row["address"], row["phone"])
```

---

## Input fields

| Field | Default | What it does |
|---|---|---|
| `cities` | nyc, chicago | Which cities to include |
| `openedWithinDays` | 30 | First permit inspection in the last N days |
| `includeNotYetOpen` | true | NYC places inspected before they open |
| `cuisinesOrTypes` | – | Words in cuisine (NYC) or facility type (Chicago) |
| `areas` | – | NYC borough, neighborhood code or ZIP |
| `keywords` | – | Words in the restaurant name |
| `maxResults` | 50 | Total cap per run |

---

## Pricing

**$0.002 per restaurant delivered.** 1,000 new restaurants cost $2.

| Option | 1,000 new restaurants |
|---|---|
| **New Restaurant Openings** | **$2** |
| Paid new restaurant lead lists | $100s per month |
| Checking health department sites by hand | hours every week |

---

## Common use cases

- **Weekly lead list** of new restaurants for a sales team
- **Territory routing** with ZIP, borough and coordinates
- **Opening-soon outreach** using NYC non-operational inspections
- **Market maps** of new cuisines by neighborhood
- **Datasets** on restaurant openings for research or AI

---

## Tips for best results

- Schedule a weekly run with **Opened within days** at 7.
- NYC rows carry a phone number; Chicago rows do not, so pair them with a local business search.
- A Chicago `Fail` on the license inspection usually means a re-inspection follows within days, so the place is still opening.

---

## Pairs well with

- [US City New Businesses](https://apify.com/Turboextract/us-city-new-businesses): new business licenses in Chicago, Los Angeles and San Francisco
- [NYC New Business Licenses](https://apify.com/Turboextract/nyc-new-business-licenses): new DCWP licenses in New York City
- [New York New Liquor Licenses](https://apify.com/Turboextract/new-york-new-liquor-licenses): new bars and restaurants licensed to serve alcohol

---

## FAQ

**Do I need a key?** No. The actor reads the NYC DOHMH restaurant inspection results and the Chicago food inspections datasets.

**What counts as a new restaurant?** NYC: its first pre-permit initial inspection. Chicago: its first license inspection, which every new food license needs.

**How fresh is the data?** Both cities update daily, usually one to two days behind.

**Does it cover other cities?** NYC and Chicago for now. Tell us on Discord which city to add next.

---

## SEO keywords

new restaurant openings, new restaurants NYC, new restaurants Chicago, restaurant leads, restaurant opening list, new restaurant data, food service leads, restaurant inspection data, new restaurant scraper

---

## Support

- Actor page: https://apify.com/Turboextract/new-restaurant-openings
- Issues and questions: open an issue in this repo
- Community Discord: https://discord.gg/8SrXSCpvgj

Built and maintained by [Turboextract](https://apify.com/Turboextract) on the Apify platform.

---

## License

The documentation and examples in this repository are MIT licensed. The actor itself runs on the Apify platform.
