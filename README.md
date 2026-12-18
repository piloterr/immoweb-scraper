<p align="center">
  <a href="https://www.piloterr.com"><img src="images/banner.png" alt="Immoweb Scraper API by Piloterr – scrape Immoweb data as JSON" width="100%"></a>
</p>

# Immoweb Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Immoweb Scraper API** lets you extract public data from Immoweb as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Immoweb Property API** — Get one Immoweb apartment, with price, rooms, energy rating, description, and agency.
- **Immoweb Search API** — List Immoweb apartments for sale for a place or a search URL, with price and surface.

Use it for listing monitoring, price benchmarks, stock sourcing or market analytics on second-hand and vehicle marketplaces.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Immoweb Property API](#immoweb-property-api) | `/v2/immoweb/property` | 200 | Get one Immoweb apartment, with price, rooms, energy rating, description, and agency. |
| [Immoweb Search API](#immoweb-search-api) | `/v2/immoweb/search` | 200 | List Immoweb apartments for sale for a place or a search URL, with price and surface. |

## Table of contents

- [How it works](#how-it-works)
- [Immoweb Property API](#immoweb-property-api)
- [Immoweb Search API](#immoweb-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Immoweb Property API

Get one Immoweb apartment, with price, rooms, energy rating, description, and agency.

`GET | POST https://api.piloterr.com/v2/immoweb/property` · **200 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | An Immoweb listing URL under /annonce/. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/immoweb/property",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.immoweb.be/fr/annonce/appartement/a-vendre/uccle/1180/22074075",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type ImmowebProperty = {
  id?: string;
  url?: string;
  name?: string;
  floor?: number;
  image?: string;
  price?: number;
  images?: string[];
  surface?: number;
  bedrooms?: number;
  location?: string;
  bathrooms?: number;
  posted_at?: string;
  description?: string;
  seller_name?: string;
  seller_type?: string;
  seller_phone?: string;
  energy_rating?: string;
  price_display?: string;
  property_type?: string;
  construction_year?: number;
};

const params = new URLSearchParams({
  "query": "https://www.immoweb.be/fr/annonce/appartement/a-vendre/uccle/1180/22074075",
});

const response = await fetch(`https://api.piloterr.com/v2/immoweb/property?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as ImmowebProperty;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/immoweb/property
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.immoweb.be/fr/annonce/appartement/a-vendre/uccle/1180/22074075"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "22074075",
  "url": "https://www.immoweb.be/fr/annonce/appartement/a-vendre/uccle/1180/22074075",
  "name": "Uccle / Saint job - Appartement neuf 1 chambre avec terrasse",
  "floor": 1,
  "image": "https://media-resize.immowebstatic.be/classifieds/d8ec6927-167c-4cad-b1b0-66b7d594b3a1/736x736/75902e13b495217195af90ea50466ec1.jpg",
  "price": 360000,
  "images": [
    "https://media-resize.immowebstatic.be/classifieds/d8ec6927-167c-4cad-b1b0-66b7d594b3a1/736x736/75902e13b495217195af90ea50466ec1.jpg"
  ],
  "surface": 76,
  "bedrooms": 1,
  "location": "1180 Uccle",
  "bathrooms": 1,
  "posted_at": "2026-12-18",
  "description": "Victoire Junot vous propose, dans le nouveau projet ST-JOB-DOLEZ, un BEL APPARTEMENT 1 CHAMBRE au 1er étage.",
  "seller_name": "example",
  "seller_type": "agency",
  "seller_phone": "+3223751010",
  "energy_rating": "B",
  "price_display": "360 000 €",
  "property_type": "apartment",
  "construction_year": 2025
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string |  |
| `url` | string |  |
| `name` | string |  |
| `floor` | integer |  |
| `image` | string |  |
| `price` | integer |  |
| `images` | string[] |  |
| `surface` | integer |  |
| `bedrooms` | integer |  |
| `location` | string |  |
| `bathrooms` | integer |  |
| `posted_at` | string |  |
| `description` | string |  |
| `seller_name` | string |  |
| `seller_type` | string |  |
| `seller_phone` | string |  |
| `energy_rating` | string |  |
| `price_display` | string |  |
| `property_type` | string |  |
| `construction_year` | integer |  |

## Immoweb Search API

List Immoweb apartments for sale for a place or a search URL, with price and surface.

`GET | POST https://api.piloterr.com/v2/immoweb/search` · **200 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | A keyword is added to the apartments-for-sale path. A search URL is used as given, including page. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/immoweb/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "uccle",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type ImmowebSearch = {
  results?: {
    id?: string;
    url?: string;
    name?: string;
    image?: string;
    price?: number;
    surface?: number;
    bedrooms?: number;
    location?: string;
    price_display?: string;
    property_type?: string;
  }[];
  pagination?: {
    next?: string;
    page?: number;
    per_page?: number;
    total_pages?: number;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "query": "uccle",
});

const response = await fetch(`https://api.piloterr.com/v2/immoweb/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as ImmowebSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/immoweb/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "uccle"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "22074075",
      "url": "https://www.immoweb.be/fr/annonce/appartement/a-vendre/uccle/1180/22074075",
      "name": "Uccle / Saint job - Appartement neuf 1 chambre avec terrasse",
      "image": "https://media-resize.immowebstatic.be/classifieds/d8ec6927-167c-4cad-b1b0-66b7d594b3a1/736x736/75902e13b495217195af90ea50466ec1.jpg",
      "price": 360000,
      "surface": 76,
      "bedrooms": 1,
      "location": "1180 Uccle",
      "price_display": "360 000 €",
      "property_type": "Appartement"
    }
  ],
  "pagination": {
    "next": "https://www.immoweb.be/fr/recherche/appartement/a-vendre?page=2",
    "page": 1,
    "per_page": 60,
    "total_pages": 581,
    "total_results": 34827
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] |  |
| `results[].id` | string |  |
| `results[].url` | string |  |
| `results[].name` | string |  |
| `results[].image` | string |  |
| `results[].price` | integer |  |
| `results[].surface` | integer |  |
| `results[].bedrooms` | integer |  |
| `results[].location` | string |  |
| `results[].price_display` | string |  |
| `results[].property_type` | string |  |
| `pagination` | object |  |
| `pagination.next` | string |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | integer |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Property | Search |
|---|---|---|
| cURL (Bash) | [`property`](examples/curl/property.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`property`](examples/php/property.php) | [`search`](examples/php/search.php) |
| C# | [`property`](examples/csharp/Property.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`property`](examples/go/property.go) | [`search`](examples/go/search.go) |
| Java | [`property`](examples/java/PropertyExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`property`](examples/ruby/property.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`property`](examples/nodejs/property.mjs) | [`search`](examples/nodejs/search.mjs) |

## Practical use cases

- **Listing monitoring** — Get alerted when new ads matching your criteria are published.
- **Price benchmarks** — Compute market prices per model, category or location.
- **Sourcing** — Find stock, vehicles, parts or equipment faster than manual browsing.
- **Market analytics** — Measure supply, turnover and pricing trends over time.
- **Data products** — Feed valuation models and dashboards with structured listings.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — Immoweb plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Immoweb?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/immoweb/property` **200**, `/v2/immoweb/search` **200**. See the [Piloterr website](https://www.piloterr.com) for plans.

### What data does the Immoweb API return?

Each endpoint returns structured JSON: **Immoweb Property** — `id`, `url`, `name`, `floor`, `image`, `price`; **Immoweb Search** — `results[]`, `results[].id`, `results[].url`, `results[].name`, `results[].image`, `results[].price`.

### Which languages are supported?

Any language that can make an HTTP request. This README shows Python and TypeScript; the [`examples/`](examples) folder contains cURL, PHP, C#, Go, Java, Ruby and Node.js.

## Official SDKs

Use Piloterr from your own language with a typed client:

| SDK | Package | Install |
| --- | --- | --- |
| Node.js | [`@piloterr/sdk`](https://www.npmjs.com/package/@piloterr/sdk) | `npm install @piloterr/sdk` |
| Python | [`piloterr`](https://pypi.org/project/piloterr/) | `pip install piloterr` |
| Go | [`piloterr-go`](https://pkg.go.dev/github.com/piloterr/piloterr-go) | `go get github.com/piloterr/piloterr-go` |
| .NET | [`Piloterr`](https://www.nuget.org/packages/Piloterr) | `dotnet add package Piloterr` |
| Ruby | [`piloterr`](https://rubygems.org/gems/piloterr) | `gem install piloterr` |
| PHP | [`piloterr/sdk`](https://packagist.org/packages/piloterr/sdk) | `composer require piloterr/sdk` |
| Java | [`piloterr-java`](https://github.com/piloterr/piloterr-java) | build from source, see its README |
| CLI | [`@piloterr/cli`](https://www.npmjs.com/package/@piloterr/cli) | `npm install -g @piloterr/cli` |
| MCP server | [`@piloterr/mcp`](https://www.npmjs.com/package/@piloterr/mcp) | `npx -y @piloterr/mcp` |

## Related scrapers

- [Aqar Scraper API](https://github.com/piloterr/aqar-scraper)
- [Automobile.tn Scraper API](https://github.com/piloterr/automobiletn-scraper)
- [Autoplius Scraper API](https://github.com/piloterr/autoplius-scraper)
- [AutoScout24 Scraper API](https://github.com/piloterr/autoscout24-scraper)
- [Autotalli Scraper API](https://github.com/piloterr/autotalli-scraper)
- [Autotrader Scraper API](https://github.com/piloterr/autotrader-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library).
- 🔑 [Get your API key](https://app.piloterr.com).

---

<p align="center">
  <a href="https://www.piloterr.com">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Immoweb is a trademark of its respective owner. This repository is not affiliated with or endorsed by Immoweb. Examples are released under the MIT license.</sub>
