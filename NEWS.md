# ffscrapr (development version)

- `sleeper_draft()` introduced to retrieve Sleeper drafts by ID - this better 
supports mock draft retrieval also. (#395) (v1.4.8.01)
- `ff_starters.espn_conn()` now retrieves projected scores by statSourceId which
should be more robust (#397, thank you @logan-888!) (v1.4.8.02)
- `ff_startpositions.sleeper_conn()` now properly handles leagues with flex
positions that did not have dedicated posititions (#400, thank you @mcarman8!) 
(v1.4.8.03)
- `ff_scoring.mfl_conn()` now works better with new dplyr versions (#402) (v1.4.8.04)
- `ff_schedule.mfl_conn()` bug fixed re: removing bad spreads (#403) (v1.4.8.05)
- `ff_franchises()`, `ff_playerscores()`, `ff_rosters()` fleaflicker methods now 
respect `season` in connection object (v1.4.8.06) (#408, thank you @RandalMorris!)
- `ff_rosters()` fleaflicker method now accepts `week` argument (v1.4.8.06)
- `ff_starters()` fleaflicker method expands to show injury data from box score 
and keep NA data where a player is not in a slot.  (v1.4.8.07)
- Silence a whack of tidyverse crap (v1.4.8.09)
- Deprecate `nflfastr_weekly()` and `nflfastr_roster()` in favour of nflreadr 
(v1.4.8.10)
- Use rlang::ns_env rather than superassign in onLoad
- Refactor testing
- Bugfix sleeper `ff_draft()` using the wrong pick number (v1.4.8.11)
- Bugfix espn `ff_starterpositions()` to have proper total starters (v1.4.8.12) (#415)
- Bugfix ff_scoringhistory to handle new-format `load_rosters()` now that it returns
row per player-team-season (v1.4.8.13) (thanks @john-b-edwards!)
- Bugfix espn `ff_franchises()` to return coalesce of name/nickname (v1.4.8.14)
- Bugfix espn `ff_starters()` to return handle multi-week formats (v1.4.8.15) (#421)
(h/t @tonyelhabr 🤠)
- Bugfix espn `ff_starters()` to return less than or equal to max week (v1.4.8.16)
- [BREAKING] `mfl_players()` and `sleeper_players()` outputs now try to return
more standardized column types (v1.4.8.17)
- `sleeper_userleagues()` output has a new column roster_id which is the same ID as franchise_id in `sleeper_rosters()` (1.4.8.19) (#436)
- `ff_playerscores()` for espn fixes position assignments (#440) (1.4.8.20)
- `ff_starter_positions.mfl_conn()` now accepts a `split` argument (defaulting to `TRUE`) and sets minimum starters to `0` for split combo positions (#399) (v1.4.8.21)
- `ff_userleagues()` for Sleeper returns zero rows for a user without leagues (#429)
and no longer errors for leagues where the user has no team (`roster_id` is `NA`)
or is a co-owner (#450) (v1.4.8.22)
- The `rate_limit` arguments of `sleeper_connect()`, `fleaflicker_connect()` and
`espn_connect()` now set the limit of their own platform only (v1.4.8.22)
- `ff_draftpicks()` for Sleeper no longer errors when a league has no traded
picks (v1.4.8.22)
- `ff_starter_positions()` for Fleaflicker reports the minimum of a D/ST slot, does
not count D/ST in `defense_starters`, and treats DB as a flex slot for CB and S
(v1.4.8.22)
- `ff_standings()` for Sleeper reads decimal point totals as hundredths, so 887
and 2 is now 887.02 instead of 887.2 (v1.4.8.22)
- `ff_scoring()` for MFL works with purrr 1.3.0, in which `purrr::vec_depth()` is
defunct (v1.4.8.22)

# ffscrapr 1.4.8

An emergency patch to get this back onto CRAN, and packaging up some longstanding 
bugfixes also. Will need to revisit testing policy in future releases.

## Fixes
- Fix `ff_league.mfl_conn()` bug which created duplicate rows for leagues with 
both an email auction and email draft. (resolves #349)
- Fix hardcoded league year in all `ff_scoringhistory()` default arguments, now 
uses `nflreadr::most_recent_season()` as the default upper bound.(resolves #347)
- Require nflreadr v1.2.0+ due to data repository change.
- `dp_values()` now explicitly returns rather than invisibly returns.
- Simplified GitHub repo to a GitHub Flow structure rather than a Git Flow 
structure for ease of maintenance.
- Re-export `nflreadr::ffverse_sitrep()` and encourage usage in bug reporting.
- Fix `ff_transactions.mfl_conn()` bug that did not return auction bids, 
resolves #354
- `ff_league.espn_conn()` now counts TQB when evaluating qb_type and qb_count, 
resolves #367
- `ff_starter_positions.mfl_conn()` now splits RB+WR and RB+WR+TE positions into 
their own positional rows and resummarises
- `sleeper_connect()` now warns if you use a non-character league_id parameter -
Sleeper league IDs are too long (18 characters) and longdouble support is 
inconsistent from OS to OS
- `ff_standings.mfl_conn()` changed to adapt to MFL API changes as documented in 
[2022 API release notes](https://api.myfantasyleague.com/2022/site_news?ARTICLE=1658765676), 
resolves #366
- `ff_starters.sleeper_conn()` bugfixed for API change (last-scored-leg -> leg)
- `ff_scoring()` fixed for dev purrr issues
- `ff_transactions.flea_conn()` bugfixed for infinite loop problem, resolves #356 
(thank you @jdegregorio!)
- 

---

# ffscrapr 1.4.7

The main goal of v1.4.7 is to patch some minor bugs and to pre-emptively correct 
issues related to upstream dependency `tidyr`.

## Changes
- Fix `ff_scoringhistory.flea_conn()` kicking bug.
- Fix `ff_schedule.mfl_conn()` NA bug.
- Remove lubridate dep
- Update `.espn_stat_map()` to add threshold-based scoring and fix a missing 
defensive scoring setting 
- Update `ff_scoringhistory.espn_conn()` to add threshold calcs. (thank you, 
@scottfrechette!)
- Fix `espn_potentialpoints()` to move regular flex ahead of superflex 
- `ff_scoring()` for MFL gets some tweaks to support changes to tidyr (thanks, 
@DavisVaughan!)

## Thanks

Grateful to: 
[&#x0040;davisderodes](https://github.com/davisderodes), 
[&#x0040;DavisVaughan](https://github.com/DavisVaughan), 
[&#x0040;draftydesert277](https://github.com/draftydesert277), 
[&#x0040;scottfrechette](https://github.com/scottfrechette), and 
[&#x0040;TheMathNinja](https://github.com/TheMathNinja) for their contributions 
to this release - feedback, issues, and PRs!

---

# ffscrapr 1.4.6

The main goal of v1.4.6 is to patch some minor bugs, introduce a unified 
dependency on nflreadr, and add some support for kicker scoring.

## New features

- `ff_template()` adds a template connection for `ff_starter_positions()`, 
`ff_scoring()`, and `ff_scoringhistory()` to more easily pull common scoring 
emplates.
- Add kicker stat mappings for `ff_scoringhistory()` and support ~ most kicker 
scorings (MFL's may be weird.)

## Minor changes

- `ff_league()` for MFL now returns league type ("dynasty", "keeper", "redraft") 
if the field is set.
- `ff_league()` for MFL now returns draft type (e.g. "email draft", "live 
auction") if the field is set.
- `ff_league()` for MFL now returns draft player pool (e.g. "Rookie", "Veteran", 
"Both") if the field is set. (These three changes fix #311, thanks @maat7043!)
- `ff_schedule()` for ESPN now credits a bye team with a win instead of causing 
an error.
- `espn_getendpoint()` no longer returns an error for seasons prior to 2018. 
(Thanks, @JoeSydlowski!)
- `nflfastr_weekly()` and `nflfastr_roster()` now use the 
[nflreadr](https://nflreadr.nflverse.com) package functions back-end
- Added some names to the name database, c/o @scasanova via #320 - thank you, 
Santiago!
- `ff_starters()` for ESPN now also tries to return a projected score for the 
week - thank you, @scottfrechette! Resolves #323.
- `ff_schedule()` for Sleeper no longer broken - resolves #322.
- `ff_schedule()` for MFL now returns NA as the result for unplayed games and 
becomes consistent with other platforms.
- `ff_scoringhistory()` for MFL now parses decimal ranges correctly
- Refactor `ff_scoringhistory()` into memoisable pieces (`.nflfastr_offense_long`,
`.nflfastr_kicker_long`, `.nflfastr_roster`)
- Update http error messages for user readability.
- Minimum R version bumped to 3.6.0 - nflreadr uses RDS versions that require a 
minimum of R3.6.

## Thanks

Immensely grateful to: Joe Sydlowski, Matt Spencer, Santiago Casanova, Scott 
Frechette, and all others who raised issues and contributed code towards this
release!

---

# ffscrapr 1.4.5

The main goal of v1.4.5 is to comply with CRAN somehow testing our examples.

## Minor changes

- `ff_league()` for ESPN now works for non-ppr leagues.
- Include `try()` in all examples because apparently `\donttest` doesn't do 
anything anymore 😡 (fixes #308)

---

# ffscrapr 1.4.4

The main goal of v1.4.4 is to patch minor bugs and to add some minor extensions 
such as an HTML cleaning function. v1.4.4 is also served from a different github 
organization and website domain.

## Minor changes

- `mfl_getendpoint()` and similar get_endpoint functions have an improved print 
method that tells you whether the request was successful.
- Added errorhandling for ESPN methods of `ff_starters()`, `ff_transactions()`, 
`ff_rosters()`, `espn_potentialpoints()`, `ff_draft()`. Fixes #297, thanks for 
the report @jpiburn!
- Added message to warn if memoise is turned off, onAttach.
- `ff_transactions()` now correctly handles leagues using waiver priority, 
fixes #299 - thanks for the report @BarkovMVP!
- `ff_league()` for Sleeper now identifies best ball leagues, fixes #300
- `ff_scoring()` for MFL now has a `points_type` column that is either "each" or 
"once" - this helps delineate fantasy points awarded for meeting 
thresholds/bonuses from points awarded per-stat, fixes #301 
- `ff_scoringhistory()` for MFL applies the new `ff_scoring()` `points_type` 
column to calculate scoring history. This should result in more sensible results 
for leagues with bonus scoring! Fixes #301. 
- Add more mismatch names (Michael -> Mike Vick, Chris Wells -> Beanie Wells) 
- Add `dp_clean_html()` to clean html from names (cough MFL cough) 
- `ff_starter_positions()` now handles a "range" inside of the total_starters 
column for MFL, resolves #304
- Cutover to ffverse.com domain and github organization

---

# ffscrapr 1.4.3

The main goal of v1.4.3 is to patch some minor bugs.

## Minor changes

- `ff_league()` now has a column that returns the platform's season - this is 
most useful when running ff_league in batch. Thank you to @joeflan for the 
contribution!  (Fixes #287)
- Added helper script in dev/ for switching between test cache versions.
- Added helper script in dev/ for rebuilding test cache.
- `ff_schedule()` for Sleeper now should extend into playoff weeks. (Fixes #289) 
- `ff_draft()` for Sleeper now has an auction_amount column if it is an auction 
draft. (Fixes #291)
- `dp_cleannames()` now can flip names originally presented in LastName, FirstName 
order into First Last, and also has a custom name database to convert common 
alternate names to a unified one.
- `nflfastr_stat_mapping` and `dp_name_mapping` are namespaced within the package, 
so that they can be used internally and externally a little more robustly.
- Rebuilt test cache in ffscrapr-tests.

---

# ffscrapr 1.4.2

The main goal of v1.4.2 is to patch some minor bugs.

## Minor changes

- `espn_rosters` now has a `week` argument to return a specific week of data. 
(Fixes #276, thanks @scottfrechette!)
- `ff_scoringhistory` now tries to return a platform-specific player ID, where 
available. (Fixes #275)
- Roxygen configured to use markdown (with the roxygen2md package) - hopefully 
fixes the lifecycle badge issues?
- `sleeper_players()` - gsis_id gets `str_squish` applied to it to resolve some 
stowaway whitespaces.
- `mfl_players()` - add `any_of` handling for columns to handle column name 
changes.
- `sleeper_transactions` now handles offseason transactions correctly

---

# ffscrapr 1.4.1

The main goal of v1.4.1 is to patch some issues raised by CRAN checks and also 
correct some bugs in the new experimental `ff_scoringhistory` and 
`ff_starter_positions` functions released in v1.4.0. 

## New features

- `nflfastr_stat_mapping` is a dataframe that maps nflfastr columns to fantasy 
scoring rules, and is now exported for end-user usage. It is primarily used 
inside of `ff_scoringhistory()`.

## Minor changes

- Added `release_questions` to help remind me to maintain test infrastructure
- `mfl_starter_positions` now correctly calculates offensive starters (first via 
"iop_starters" if defined and then otherwise by subtracting idp starters) as well 
as kdst_starters (Resolves #264)
- Redirected nflfastr download functions to the new nflverse/ repository locations. 
(Resolves #268)
- `.ffscrapr_env` relocated from being a child of the base environment to being a 
child of the empty environment (Resolves #269)
- `ff_scoringhistory` refactored and adds better support for MFL's fumbles and 
firstdowns. (Resolves #265)

---

# ffscrapr 1.4.0

The main goal of v1.4.0 is to add preliminary support for connecting ffscrapr to
nflfastR weekly data, and to clean up bugs from v1.3.0. Huge thanks goes to 
[Joe Sydlowski](https://twitter.com/JoeSydlowskiFF) for his contributions on 
scoring history (and everything else DynastyProcess!)

## New Features
- `nflfastr_weekly()` imports weekly offensive statistics from nflfastR's 
[data repository](https://github.com/nflverse/nflverse-data).
- `nflfastr_rosters()` imports team rosters from nflfastR's 
[roster repository](https://github.com/nflverse/nflverse-rosters).
- `ff_scoringhistory()` connects your league's scoring settings to the nflfastr 
data (c/o the functions above), and allows you to reconstruct historical scoring 
for your league!
- `ff_starter_positions()` describes the starter rules for each player/position, 
including min and max starters at each position accounting for flex spots. This 
should be useful for calculating things like value over replacement!

## Breaking Changes
- `ff_scoring` for ESPN loses the "override_pos" which only had a value of 16 for 
D/ST specific rules
- `ff_scoring` rules for ESPN and Sleeper have been expanded from one line per 
rule to one line per position per rule

## Minor Changes

- Force `mfl_playerscores` to use season + league specific players call where 
possible (#239)
- Reduce minimum rows for `flea_rosters` test to 200, which fixes an API check 
issue (#242)
- Switching memoise backend to cachem package, fixes CRAN check issue where 
digest is no longer imported by memoise. Cachem also apparently more performant! 
(#244)
- `sleeper_transactions` now correctly handles multiple dropped players in one 
transaction. (#246).
- `mfl_transactions` - adds numeric string parsing to fix bug in auction bid 
amount
-  `mfl_draft` now calculates age as of timestamp and also adds an overall 
column. (#259, #260)

---

# ffscrapr 1.3.0

The main goal of ffscrapr 1.3.0 is to add support for the ESPN platform. It also
includes several bug fixes, code quality improvements, and a major refactor of 
tests to reduce overall package size. 

A huge thank-you goes to [Tony ElHabr](https://twitter.com/TonyElHabr) for his 
contributions to the package for the ESPN methods.

### Breaking Changes

- `custom_players` arguments are deprecated for MFL - it will now return them by
default. 

### ESPN Details
 
ESPN is a tricky and undocumented API. Private leagues are accessible if you use
the SWID/ESPN_S2 authentication arguments, which are a lot like API keys - see 
the ESPN authentication vignette.

Unsupported functions: 

- `ff_draftpicks()` - this does not apply to ESPN primarily because it does not 
support draft pick trades. 
- `ff_userleagues()` - ESPN does not support looking up user's leagues, even 
when authenticated
- Username and password features - ESPN used to have a way to authenticate via 
username/password, but this has been recently 
[made more difficult](https://github.com/cwendt94/espn-api/discussions/128). It 
is an area that can be revisited if/when the Python package manages it, but at 
this time will only be accessible with the SWID/ESPN_S2 keys. 

### New Functions

- `dp_cleannames()` is a utility function for cleaning player names that removes 
common suffixes, periods, and apostrophes.
- `espn_potentialpoints()` calculates the optimal lineup for each week.

### Minor patches

- Converted GET requests to use `httr::RETRY` instead - this adds some robustness 
for server-side issues. As suggested by Maelle Salmon's blog post on 
[not reinventing the wheel](https://blog.r-hub.io/2020/04/07/retry-wheel/).
- Added some type conversions and renaming for snake_case consistency to 
mfl_rosters and mfl_playerscores
- Fixed bug in MFL's `ff_playerscores()` function so that it correctly pulls 
older names. (Resolves #196)
- Refactored all tests to move test cache files to a separate/non-package 
location (https://github.com/ffverse/ffscrapr-tests) - so that it is not included 
in CRAN's package sizing
- Fixed bugs in MFL's `ff_starters()` function - bad default arg, bad players 
call. (Fixes #202)
- Resolve MFL's playerscores to handle vectorized request (Fixes #206)
- Resolve bugs related to .fn_choose_season for tests (Fixes #217, #219)
- Resolved bug in MFL's `ff_rosters()` by adding a week parameter (Fixes #215)
- Coerced `ff_transactions()` bid_amount into a numeric (Fixes #210)
- Removed bye franchises from `ff_starters()` (Fixes #212)

---

# ffscrapr 1.2.2

Minor patches to dp_import functions to address issues discovered by CRAN checks. 

~~Also adds minor helper function, `dp_cleannames()`, which is a utility function 
for cleaning player names that removes common suffixes, periods, and apostrophes.~~ 

Messed up the export here, whoops. Fixing for next release.

### Minor patches
-  Refactored `dp_values()` and `dp_playerids()` functions to use httr backend 
for compat with httptest, preventing CRAN errors.
- Added inst-level redactor for httptest. 

---

# ffscrapr 1.2.1

### Minor patches

-   Caching vignette outputs in tests/testthat to making vignette-rebuilding less 
internet reliant
-   Changing the league_id output of `sleeper_userleagues` to be a character 
column (because of cran no-longdouble support)

---

# ffscrapr 1.2.0

The main goal of ffscrapr 1.2.0 is to add a full set of methods for Fleaflicker. 
This release also adds improved caching options, including writing to your 
filesystem for persistent caching (see the vignette!), and one hotfix for 
sleeper_getendpoint.

### BREAKING CHANGES

-   `sleeper_getendpoint()` now behaves more like the other getendpoint 
functions - first argument is the endpoint and any further args are passed as 
query parameters.

### Other tweaks to existing platforms/methods

-   Small copyedits to existing vignettes.
-   Added filesystem cache capabilities and a vignette to detailing how to 
use it.

### Fleaflicker notes

All functions now have Fleaflicker methods! Here are notes about what ***isn't*** 
the same:

-   `fleaflicker_players()` requires a connection/leagueID by default - acts a 
little oddly on game days as of right now.
-   `ff_playerscores()` - Fleaflicker's API returns season level data easily, 
week-level is not readily available yet without some workarounds. Everything 
else seems to be okay.

---

# ffscrapr 1.1.0

The main goal of ffscrapr 1.1.0 is to add a full set of methods for Sleeper. Also 
adds two new generics: `ff_userleagues()` and `ff_starters()`.

### New generic functions

Here is a list of new functions available at the top level (ie for all platforms)

-   `ff_userleagues()` returns a list of user leagues. This is deployed slightly 
differently for MFL and Sleeper - MFL requires authentication to access user's 
leagues, while Sleeper doesn't have authentication so you can look up any user 
you like.
-   `ff_starters()` returns a list of players started/not-started each week. MFL 
will return the actual score of each player each week and calculate whether they 
were optimal, while Sleeper just returns the player themselves.

### Sleeper notes

Almost all functions now have Sleeper methods - implemented in what hopes to be 
relatively familiar manner to MFL. Outlining the specifics of what ***isn't*** 
the same:

-   `sleeper_userleagues()` is a wrapper on `ff_userleagues()` that makes it 
easier to look up user leagues without first creating a connection object.
-   `ff_playerscores()` is not available for Sleeper because Sleeper removed 
the player stats endpoint - it will generate a warning (rather than an error). 
Thinking about creating some functions to calculate scoring based on 
[nflfastr](https://www.nflfastr.com/).
-   `sleeper_getendpoint()` is a little more simple than MFL's equivalent - 
just pass a string url (minus api.sleeper.app/v1) or pass in chunks of code, the 
function will automatically paste them together with "/".
-   Added generic and method for `ff_userleagues()` - Sleeper league IDs are more 
annoying than MFL to handle, so the more intuitive way is to look up the user's 
league_ids by username first. MFL does have a parallel feature even if used for 
different purposes.
-   Added two vignettes, showing "Getting Started" as well as one for custom API 
calls

### MFL changes

-   Added method for `ff_userleagues()`
-   Added handling for offensive_points and defensive_points in `ff_standings()` 
(\#69, nice.)
-   Added `ff_starters()` as requested by \#76 (thanks, Mike!)
-   Added an `httr::handle_reset()` call to fix login-caching bug.
-   Polished vignettes a little.

### Other release tweaks in 1.1.0

-   Now uses {checkmate} for testing.
-   Silently swallowing up unused args in mfl_connect and sleeper_connect.
-   Uses describeIn instead of rdname for method documentation.
-   Wrap all documentation examples in donttest - ratelimiting AND running in 
under 5 seconds each is pretty challenging!

---

# ffscrapr 1.0.0

This is the first (major) version of ffscrapr and it is intended to build out the 
full set of functions for the first API platform: MFL.

Future versions will add more platforms via methods mapped to the same functions.

Functions include: 

- `ff_connect` (and sibling `mfl_connect`) to establish connection parameters and 
ratelimiting 
- `mfl_getendpoint` as a low-level function for making GET requests from MFL 
- `ff_draft` gets draft results 
- `ff_draftpicks` gets current and future draft picks that have not yet been 
selected 
- `ff_franchises` gets franchise-level identifiers and divisions 
- `ff_league` gets league-level summaries of rules, players, and franchises 
- `ff_playerscores` gets playerweek-level scores 
- `ff_rosters` gets franchise-level rosters complete with naming 
- `ff_schedule` gets weekly fantasy schedules 
- `ff_scoring` gets scoring rules 
- `ff_standings` gets league-level season summaries 
- `ff_transactions` gets a list of all transactions and cleans them into a data 
frame.
