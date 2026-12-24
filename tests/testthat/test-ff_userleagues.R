test_that("ff_userleagues works for MFL", {
  local_mock_api()

  conn <- mfl_connect(2023,
    user_name = "dynastyprocesstest",
    password = "test1234"
  )

  leagues <- ff_userleagues(conn)

  expect_tibble(leagues, min.rows = 1, any.missing = FALSE)

  edge <- mfl_connect(2020, 54040)
  expect_error(ff_userleagues(edge), "No authentication cookie")
})

test_that("ff_userleagues works for Sleeper", {
  local_mock_api()

  conn <- sleeper_connect(2020,
    user_name = "solarpool"
  )

  full_call <- ff_userleagues(conn)
  quick_call <- sleeper_userleagues("solarpool", 2020)

  expect_tibble(full_call, min.rows = 1)
  expect_tibble(quick_call, min.rows = 1)
})

test_that("ff_userleagues works for Fleaflicker", {
  local_mock_api()

  conn <- fleaflicker_connect(
    season = 2020,
    user_email = "syd235@gmail.com"
  )

  full_call <- ff_userleagues(conn)
  quick_call <- fleaflicker_userleagues("syd235@gmail.com", 2020)

  expect_tibble(full_call, min.rows = 1)
  expect_tibble(quick_call, min.rows = 1)
})

test_that("ff_userleagues returns warning for ESPN", {
  local_mock_api()

  espn_conn <- espn_connect(season = 2020)

  expect_warning(ff_userleagues(espn_conn), regexp = "ESPN does not support")
})

test_that("ff_userleagues works for Sleeper leagues where the user owns no roster", {
  testthat::local_mocked_bindings(sleeper_getendpoint = function(endpoint, ...) {
    list(content = switch(as.character(endpoint),
      "user/no-roster" = list(user_id = "u1"),
      "user/u1/leagues/nfl/2024" = list(
        list(name = "Member", league_id = "1"),
        list(name = "Co-owner", league_id = "2")
      ),
      "league/1/rosters" = list(list(roster_id = 1L, owner_id = "u2", co_owners = NULL)),
      "league/2/rosters" = list(
        list(roster_id = 1L, owner_id = "u2", co_owners = NULL),
        list(roster_id = 2L, owner_id = "u3", co_owners = list("u1"))
      ),
      # league/1/users and league/2/users
      list(list(user_id = "u1", display_name = "Name", metadata = list(team_name = "Team")))
    ))
  })

  leagues <- sleeper_userleagues("no-roster", 2024)

  expect_equal(leagues$franchise_name, c("Team", "Team"))
  expect_identical(leagues$roster_id, c(NA, 2L))
})

test_that("ff_userleagues returns zero rows for a Sleeper user without leagues", {
  testthat::local_mocked_bindings(sleeper_getendpoint = function(endpoint, ...) {
    list(content = switch(as.character(endpoint),
      "user/no-leagues" = list(user_id = "u0"),
      "user/u0/leagues/nfl/2024" = list()
    ))
  })

  leagues <- sleeper_userleagues("no-leagues", 2024)

  expect_equal(nrow(leagues), 0)
  expect_named(leagues, c("league_name", "league_id", "franchise_name", "franchise_id", "roster_id"))
})
