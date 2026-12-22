# Iteration: 2 (22 Dec 2026): the manifest lives in the hub (aruba-data/datasets/_lovelydata-api-manifest.csv), never in this public repo: its licence notes on held rows are internal
# Iteration: 1 (21 Dec 2026)
# Builds the LovelyData static API: api/v1/<id>.csv (+ .json for files under 3 MB) and
# api/v1/catalogue.json, from api/manifest.csv. Only rows with publish = yes are built; the hub
# (knowledge-hub/aruba-data/datasets/) stays the single source, this script only copies and describes.
# Run from the repo root: Rscript tools/build_api.R
# Rows with publish = no or never are listed in the manifest for the licence check and never copied.
suppressPackageStartupMessages(library(jsonlite))
hub <- file.path(Sys.getenv("USERPROFILE"), "Documents", "GitHub", "knowledge-hub", "aruba-data", "datasets")
ce  <- file.path(Sys.getenv("USERPROFILE"), "Cornerstone Economics", "Cornerstone Economics - Documents",
                 "ADMINISTRATION", "Product development")
base <- "https://lovelydata.org/api/v1/"
out <- file.path("api", "v1"); dir.create(out, recursive = TRUE, showWarnings = FALSE)
unlink(list.files(out, full.names = TRUE))   # rebuilt from scratch every time: a withdrawn dataset disappears

m <- read.csv(file.path(hub, "_lovelydata-api-manifest.csv"), stringsAsFactors = FALSE, check.names = FALSE)
m <- m[m$publish == "yes", ]
src_path <- function(p) if (startsWith(p, "CE:")) file.path(ce, sub("^CE:", "", p)) else file.path(hub, p)

# Iteration: 1 - copy each file, describe its columns, add JSON for the smaller ones
entries <- lapply(seq_len(nrow(m)), function(i) {
  r <- m[i, ]; f <- src_path(r$hub_path)
  if (!file.exists(f)) stop("Missing source for ", r$id, ": ", f)
  d <- read.csv(f, check.names = FALSE, na.strings = c("", "NA"), stringsAsFactors = FALSE)
  file.copy(f, file.path(out, paste0(r$id, ".csv")), overwrite = TRUE)
  files <- list(csv = paste0(base, r$id, ".csv"))
  if (file.size(f) < 3e6) {
    write_json(d, file.path(out, paste0(r$id, ".json")), dataframe = "rows", na = "null", digits = NA)
    files$json <- paste0(base, r$id, ".json")
  }
  list(id = r$id, title = r$title, topic = r$topic, coverage = r$coverage, source = r$source,
       description = r$description, rows = nrow(d),
       columns = lapply(names(d), function(n) list(name = n, type = class(d[[n]])[1])),
       files = files, updated = format(file.mtime(f), "%Y-%m-%d"))
})
cat_obj <- list(
  name = "LovelyData open data API", version = "v1", generated = format(Sys.Date()),
  base_url = base,
  terms = paste("Public series, republished with attribution. Cite the original source named in each entry",
                "and LovelyData (lovelydata.org). Figures are as published by the source; check the source for revisions."),
  datasets = entries)
write_json(cat_obj, file.path(out, "catalogue.json"), auto_unbox = TRUE, pretty = TRUE)
message("Built ", length(entries), " datasets into ", out, " (", round(sum(file.size(list.files(out, full.names = TRUE))) / 1e6, 1), " MB)")
