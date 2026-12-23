#### MFL ff_starter_positions ####

#' MFL ff_starter_positions
#'
#' @param conn the list object created by `ff_connect()`
#' @param split logical: if `TRUE` (default), splits combined positions (e.g. `WR+TE`, `DT+DE`) into individual rows with a minimum of `0L` for the combined slot. If `FALSE`, combined positions are returned unsplit. Note that when `split = TRUE`, individual position minimums and maximums do not reflect group constraints across combined slots such as `DT+DE` or `CB+S`.
#' @param ... other arguments (currently unused)
#'
#' @describeIn ff_starter_positions MFL: returns minimum and maximum starters for each player position.
#'
#' @examples
#' \donttest{
#' try({ # try only shown here because sometimes CRAN checks are weird
#'   dlfidp_conn <- mfl_connect(2020, league_id = 33158)
#'   ff_starter_positions(conn = dlfidp_conn)
#' }) # end try
#' }
#'
#' @export

ff_starter_positions.mfl_conn <- function(conn, split = TRUE, ...) {
  checkmate::assert_flag(split)

  starter_positions <- mfl_getendpoint(conn, "league") %>%
    purrr::pluck("content", "league", "starters") %>%
    list() %>%
    tibble::tibble() %>%
    tidyr::hoist(
      1,
      "total_starters" = "count",
      "defense_starters" = "idp_starters",
      "offense_starters" = "iop_starters",
      "position"
    ) %>%
    tidyr::unnest_longer("position") %>%
    tidyr::hoist("position", "pos" = "name", "limit") %>%
    tidyr::separate("limit", into = c("min", "max"), sep = "\\-", fill = "right") %>%
    dplyr::mutate(total_starters = dplyr::if_else(stringr::str_detect(.data$total_starters, "\\-"),
      stringr::str_extract(.data$total_starters, "([0-9]+)$") %>%
        unlist(),
      .data$total_starters
    )) %>%
    dplyr::mutate_at(c("min", "max", "total_starters"), as.integer) %>%
    dplyr::mutate(
      max = dplyr::coalesce(.data$max, .data$min),
      defense_starters = dplyr::coalesce(as.integer(.data[["defense_starters"]]), 0),
      kdst_starters = sum(.data$pos %in% c("DEF", "PK", "PN", "TMPK", "TMPN", "Coach", "ST") * .data$min),
      offense_starters = dplyr::coalesce(
        as.integer(.data[["offense_starters"]]),
        as.integer(.data$total_starters) - .data$defense_starters - .data$kdst_starters
      )
    )

  if (split) {
    starter_positions <- starter_positions %>%
      dplyr::mutate(
        min = dplyr::if_else(stringr::str_detect(.data$pos, "\\+"), 0L, .data$min)
      ) %>%
      tidyr::separate_rows("pos", sep = "\\+") %>%
      dplyr::group_by(
        .data$pos,
        .data$offense_starters,
        .data$defense_starters,
        .data$kdst_starters,
        .data$total_starters
      ) %>%
      dplyr::summarise(
        min = sum(.data$min, na.rm = TRUE),
        max = sum(.data$max, na.rm = TRUE),
        .groups = "drop"
      )
  }

  starter_positions <- starter_positions %>%
    dplyr::select(
      "pos",
      "min",
      "max",
      "offense_starters",
      "defense_starters",
      "kdst_starters",
      "total_starters"
    )

  return(starter_positions)
}
