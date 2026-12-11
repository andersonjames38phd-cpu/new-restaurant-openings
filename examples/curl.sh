#!/usr/bin/env bash
# New Restaurant Openings - curl examples
# Replace YOUR_TOKEN with an Apify API token (https://console.apify.com/account/integrations).

set -euo pipefail

ACTOR="Turboextract~new-restaurant-openings"
TOKEN="${APIFY_TOKEN:-YOUR_TOKEN}"

# 1. New restaurants in both cities in the latest 30 days (start a run)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/runs?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "openedWithinDays": 30,
    "maxResults": 500
  }'

# 2. New Brooklyn restaurants in the last 14 days (start a run)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/runs?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "cities": [
      "nyc"
    ],
    "openedWithinDays": 14,
    "areas": [
      "Brooklyn"
    ],
    "maxResults": 200
  }'

# 3. New coffee shops and bakeries (wait and get the dataset items in one call)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/run-sync-get-dataset-items?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "openedWithinDays": 60,
    "cuisinesOrTypes": [
      "coffee",
      "bakery"
    ],
    "maxResults": 100
  }'
