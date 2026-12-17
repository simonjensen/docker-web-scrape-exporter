# docker-web-scrape-exporter

[![Pipeline](https://github.com/simonjensen/docker-web-scrape-exporter/actions/workflows/release.yaml/badge.svg?branch=main)](https://github.com/simonjensen/docker-web-scrape-exporter/actions/workflows/release.yaml)

> A Prometheus web scrape exporter - Will scrape all public available content that you can match with a CSS selector

---

## Usage

Start a container in interactive mode to update dependencies and the committed `src/package-lock.json`:

```sh
docker run -it --rm --name docker-web-scrape-exporter -v $(pwd)/src:/app -w /app -p 3000:3000 -u $(id -u ${USER}):$(id -g ${USER}) node:26-alpine sh
npm install
npm audit
```

The image installs dependencies from the lockfile with `npm ci --omit=dev`, so commit `src/package-lock.json` whenever `src/package.json` changes.


Start a scraper instance:

```sh
docker run -it --rm --name docker-web-scrape-exporter \
    -e URL=https://github.com/simonjensen \
    -e CSS_SELECTOR='body > div.logged-out.env-production.page-responsive.page-profile > div.application-main > main > div.mt-4.position-sticky.top-0.d-none.d-md-block.color-bg-default.width-full.border-bottom.color-border-muted > div > div > div.Layout-main > div > nav > a:nth-child(2) > span' \
    -e PROMETHEUS_METRIC_NAME=github_repository_count \
    -p 3000:3000 \
    ghcr.io/simonjensen/docker-web-scrape-exporter:latest
```

Fetch the scraped results:

```sh
curl -X GET http://localhost:3000
```

On startup the container logs a line such as:

```
2026-12-16T20:30:00.000Z Server started, listening on [::]:3000 (node v26.15.0, pid 1)
```
