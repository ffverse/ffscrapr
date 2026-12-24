test_that("ff_draftpicks returns a tibble of draft picks", {
  local_mock_api()

  ssb <- mfl_connect(2020, 54040)
  ssb_picks <- ff_draftpicks(ssb)

  sfb <- mfl_connect(2020, 65443)
  sfb_picks <- ff_draftpicks(sfb)

  expect_tibble(ssb_picks, min.rows = 1)
  expect_tibble(sfb_picks, nrows = 0)

  warning("sleeper draft pick test is missing :( ")

#   jml_conn <- ff_connect("sleeper", "522458773317046272", season = 2020)
#   jml_picks <- ff_draftpicks(jml_conn)
#
#   dlp <- sleeper_connect(2020, "521379020332068864")
#   dlp_picks <- ff_draftpicks(dlp)
#
#   expect_tibble(jml_picks, min.rows = 144)
#   expect_tibble(dlp_picks, min.rows = 144)

  joe_conn <- fleaflicker_connect(2020, 206154)
  joe_picks <- ff_draftpicks(joe_conn, franchise_id = 1373475)

  expect_tibble(joe_picks, min.rows = 1)

  dlp <- ff_connect("espn", 1178049)
  expect_warning(ff_draftpicks(dlp), regexp = "ESPN does not support draft pick trades")
})

test_that("ff_draftpicks works for a Sleeper league without traded picks", {
  testthat::local_mocked_bindings(sleeper_getendpoint = function(endpoint, ...) {
    list(content = switch(sub("^league/no-trades/?", "", endpoint),
      "drafts" = list(list(draft_id = "1", season = "2024", status = "complete", draft_order = list(a = 1L))),
      "traded_picks" = list(),
      "rosters" = list(list(roster_id = 1L, owner_id = "a", co_owners = NULL), list(roster_id = 2L, owner_id = "b", co_owners = NULL)),
      "users" = list(list(user_id = "a", display_name = "A", metadata = list(team_name = "A")), list(user_id = "b", display_name = "B", metadata = list(team_name = "B"))),
      list(season = "2024", settings = list(draft_rounds = 2L))
    ))
  })

  conn <- sleeper_connect(season = 2024, league_id = "no-trades")
  picks <- ff_draftpicks(conn)

  # 3 future seasons x 2 rounds x 2 franchises
  expect_equal(nrow(picks), 12)
  expect_equal(picks$franchise_id, picks$original_franchise_id)
})
