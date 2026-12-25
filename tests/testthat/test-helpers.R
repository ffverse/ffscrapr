test_that("choose season returns a character representation of a year", {
  expect_type(.fn_choose_season(), "character")
  expect_equal(.fn_choose_season("2020-03-01"), "2020")
  expect_equal(.fn_choose_season("2020-02-01"), "2019")
})

test_that(".fn_set_ratelimit creates a 'GET' function", {
  local_mock_api()

  expect_is(.fn_set_ratelimit(TRUE, "MFL", 1, 1)$get("http://httpbin.org"), "response")
  expect_is(.fn_set_ratelimit(FALSE, "MFL")$get("http://httpbin.org"), "response")
})

test_that("connect functions set the rate limit of their own platform only", {
  keys <- c("get.mfl", "get.sleeper", "get.flea", "get.espn")
  original <- mget(keys, envir = .ffscrapr_env)
  withr::defer(list2env(original, envir = .ffscrapr_env))
  changed <- function() {
    out <- keys[!mapply(identical, mget(keys, envir = .ffscrapr_env), original)]
    list2env(original, envir = .ffscrapr_env)
    out
  }

  sleeper_connect(2020, "1", rate_limit_number = 5, rate_limit_seconds = 10)
  expect_equal(changed(), "get.sleeper")
  fleaflicker_connect(2020, 1, rate_limit_number = 5, rate_limit_seconds = 10)
  expect_equal(changed(), "get.flea")
  espn_connect(2020, 1, rate_limit_number = 5, rate_limit_seconds = 10)
  expect_equal(changed(), "get.espn")

  assign("get.sleeper", function(...) stop("Sleeper limit"), envir = .ffscrapr_env)
  assign("get.flea", function(...) stop("Fleaflicker limit"), envir = .ffscrapr_env)
  expect_error(fleaflicker_getendpoint("FetchLeagueRules"), "Fleaflicker limit")
})

test_that("MFL default rate limit is 5 calls per 10 seconds", {
  original <- as.list(.ffscrapr_env)
  withr::defer(list2env(original, envir = .ffscrapr_env))
  withr::local_options(ffscrapr.cache = "off")
  ffscrapr:::.onLoad()

  for (key in c("get.mfl", "post")) {
    limits <- ratelimitr::get_rates(get(key, envir = .ffscrapr_env))
    expect_equal(unname(unclass(limits[[1]])), c(5, 10))
  }
})
