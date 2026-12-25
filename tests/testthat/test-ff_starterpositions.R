test_that("ff_starter_positions returns a tibble of starter positions", {
  local_mock_api()

  dlf <- mfl_connect(2020, 37920)
  dlf_starter_positions <- ff_starter_positions(dlf)

  expect_tibble(dlf_starter_positions, min.rows = 4)

  jml_conn <- sleeper_connect(league_id = "522458773317046272", season = 2020)
  jml_starter_positions <- ff_starter_positions(jml_conn)

  expect_tibble(jml_starter_positions, min.rows = 4)

  #Test for Issue 400
  flx_conn <- sleeper_connect(league_id = "926025334582063104", season = 2023)
  flx_starter_positions <- ff_starter_positions(flx_conn)

  expect_tibble(flx_starter_positions, min.rows = 4)

  got_conn <- fleaflicker_connect(season = 2020, league_id = 206154)
  got_starter_positions <- ff_starter_positions(got_conn)

  expect_tibble(got_starter_positions, min.rows = 10)

  tony_conn <- espn_connect(season = 2020, league_id = 899513)
  tony_starter_positions <- ff_starter_positions(tony_conn)

  expect_tibble(tony_starter_positions, min.rows = 5)
})

test_that("ff_scoring for templates return tibbles", {
  oneqb <- ff_template(roster_type = "1qb") %>% ff_starter_positions()
  sf <- ff_template(roster_type = "superflex") %>% ff_starter_positions()
  sfb11 <- ff_template(roster_type = "sfb11") %>% ff_starter_positions()
  idp <- ff_template(roster_type = "idp") %>% ff_starter_positions()

  expect_tibble(oneqb)
  expect_tibble(sf)
  expect_tibble(sfb11)
  expect_tibble(idp)
})

test_that("ff_starter_positions handles MFL combo positions (#399)", {
  conn <- mfl_connect(2023, 19740)

  combo_only_resp <- list(
    content = list(
      league = list(
        starters = list(
          count = "3",
          idp_starters = "2",
          iop_starters = "1",
          position = list(
            list(name = "WR+TE", limit = "1"),
            list(name = "DT+DE", limit = "1"),
            list(name = "CB+S", limit = "1")
          )
        )
      )
    )
  )

  with_mocked_bindings(
    mfl_getendpoint = function(...) combo_only_resp,
    .package = "ffscrapr",
    {
      split_res <- ff_starter_positions(conn)
      expect_tibble(split_res, nrows = 6, ncols = 7)
      expect_equal(split_res$pos, c("CB", "DE", "DT", "S", "TE", "WR"))
      expect_identical(split_res$min, rep(0L, 6))
      expect_identical(split_res$max, rep(1L, 6))

      unsplit_res <- ff_starter_positions(conn, split = FALSE)
      expect_tibble(unsplit_res, nrows = 3, ncols = 7)
      expect_equal(unsplit_res$pos, c("WR+TE", "DT+DE", "CB+S"))
      expect_identical(unsplit_res$min, rep(1L, 3))
      expect_identical(unsplit_res$max, rep(1L, 3))
    }
  )

  mixed_resp <- list(
    content = list(
      league = list(
        starters = list(
          count = "6",
          position = list(
            list(name = "QB", limit = "1"),
            list(name = "WR", limit = "2-3"),
            list(name = "TE", limit = "1-2"),
            list(name = "WR+TE", limit = "1-2"),
            list(name = "RB+WR+TE", limit = "1")
          )
        )
      )
    )
  )

  with_mocked_bindings(
    mfl_getendpoint = function(...) mixed_resp,
    .package = "ffscrapr",
    {
      mixed_split <- ff_starter_positions(conn)
      expect_tibble(mixed_split, nrows = 4, ncols = 7)
      expect_equal(mixed_split$pos, c("QB", "RB", "TE", "WR"))
      expect_identical(mixed_split$min, c(1L, 0L, 1L, 2L))
      expect_identical(mixed_split$max, c(1L, 1L, 5L, 6L))

      mixed_unsplit <- ff_starter_positions(conn, split = FALSE)
      expect_tibble(mixed_unsplit, nrows = 5, ncols = 7)
      expect_equal(mixed_unsplit$pos, c("QB", "WR", "TE", "WR+TE", "RB+WR+TE"))
      expect_identical(mixed_unsplit$min, c(1L, 2L, 1L, 1L, 1L))
      expect_identical(mixed_unsplit$max, c(1L, 3L, 2L, 2L, 1L))
    }
  )

  expect_error(ff_starter_positions(conn, split = "invalid"))
})

test_that("ff_starter_positions for Fleaflicker handles D/ST and DB slots", {
  testthat::local_mocked_bindings(fleaflicker_getendpoint = function(...) {
    slot <- function(label, start, eligibility = label) {
      list(label = label, group = "START", eligibility = as.list(eligibility), start = start)
    }
    slots <- list(
      slot("RB", 2L),
      slot("RB/WR", 1L, c("RB", "WR")),
      slot("D/ST", 1L),
      slot("S", 1L),
      slot("DB", 2L, c("CB", "S"))
    )
    list(content = list(rosterPositions = slots))
  })

  positions <- ff_starter_positions(structure(list(league_id = 1), class = "flea_conn"))

  expect_equal(positions$pos, c("CB", "D/ST", "RB", "S", "WR"))
  expect_equal(positions$min, c(0, 1, 2, 1, 0))
  expect_equal(positions$max, c(2, 1, 3, 3, 1))
  expect_equal(unique(positions$offense_starters), 3)
  expect_equal(unique(positions$defense_starters), 3)
  expect_equal(unique(positions$kdst_starters), 1)
})
