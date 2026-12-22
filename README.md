# lovelydata.org

Public site of LovelyData, a trade name of Capstone Research Group VBA (Aruba). Static HTML served by GitHub Pages from `main`; **push to `main` = publish**.

- `index.html` - landing page (LovelyData palette, white background).
- `aruba-population/index.html` - interactive population pyramid, 1991-2025. **Do not edit here.** It is generated in the knowledge hub by `01-projects/aruba-demographic-pyramid/build_delta_pyramid.R` from CBS data documented in `aruba-data/datasets/cbs-population-age-sex/`; rebuild there and copy the output in.
- `data/index.html` - the database catalogue. One JSON block in the page lists the series; **public sources only** (no TES microdata or other internal sets). Add a row when a public dataset lands in the hub `aruba-data/CATALOG.md`.
- `aruba-night-lights/index.html` - night lights 2012-2025, two-year slider. **Do not edit here.** Generated in the CE library (`ADMINISTRATION/Product development/Aruba night lights/R/08_web_slider.R` with `web_slider_template.html`) from NASA Black Marble VNP46A4; rebuild there and copy the output in.
- `api/` - the open data API. The manifest in the hub (`aruba-data/datasets/_lovelydata-api-manifest.csv`, never in this repo: its notes on held rows are internal) decides what is published (`publish = yes` only; `no` and `never` rows are there for the licence check and are never copied). `tools/build_api.R` copies the files from the hub `aruba-data/datasets/` into `api/v1/` and writes `catalogue.json`; rerun it after any dataset update. `api/index.html` is the documentation page. Never hand-edit `api/v1/`.
- `assets/` - logo and preview images.
- `CNAME` - custom domain `lovelydata.org` (DNS at GoDaddy; mail stays on the GoDaddy Microsoft 365 mailbox, so never touch the MX, TXT or autodiscover records).

**Never name Lay Hing de Kort-Yee on this site** (Rendell, 18 Oct 2026: she does not want to be drawn into his side projects). Contact names Rendell only.
