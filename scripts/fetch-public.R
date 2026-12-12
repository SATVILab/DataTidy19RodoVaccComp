local({
  dest <- "_data_raw/public"
  if (dir.exists(dest) && length(list.files(dest, all.files = TRUE, no.. = TRUE))) {
    stop("Public inputs already exist. Use a fresh checkout or skip the download.")
  }
  zip <- tempfile(fileext = ".zip")
  on.exit(unlink(zip))
  download.file(
    "https://github.com/SATVILab/DataTidy19RodoVaccComp/releases/download/archive/data-raw-public-v1.9.0.zip",
    zip, mode = "wb"
  )
  stopifnot(digest::digest(file = zip, algo = "sha256") ==
    "18ec5b4090d1a5ec219938a021a2002b01721f7d3da1d5a883a0e6a465a5f0aa")
  unzip(zip, exdir = dest)
})
