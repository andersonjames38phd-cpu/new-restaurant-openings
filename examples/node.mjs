// New Restaurant Openings - Node.js example
// npm install apify-client
// APIFY_TOKEN=your_token node node.mjs
import { ApifyClient } from 'apify-client';

const client = new ApifyClient({ token: process.env.APIFY_TOKEN });

// New Brooklyn restaurants in the last 14 days
const run = await client.actor('Turboextract/new-restaurant-openings').call({
    "cities": [
        "nyc"
    ],
    "openedWithinDays": 14,
    "areas": [
        "Brooklyn"
    ],
    "maxResults": 200
});

const { items } = await client.dataset(run.defaultDatasetId).listItems();
for (const item of items) {
    console.log(item.name, item.address, item.phone);
}
