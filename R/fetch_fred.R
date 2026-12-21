# tidyusmacro::getFRED() with retries. FRED's server has refused the refresh
# runner with 403 for minutes at a time, and getFRED() drops a series it can't
# download and returns the rest. A partial download is an error here, so the
# whole request is tried again and a chart never builds on missing series.
fetch_fred_series <- purrr::insistently(
  \(...) {
    series <- tidyusmacro::getFRED(...)
    if (ncol(series) - 1 < length(c(...))) stop("FRED did not return every series")
    series
  },
  purrr::rate_backoff(pause_base = 30, pause_cap = 300, max_times = 5),
  quiet = FALSE
)
