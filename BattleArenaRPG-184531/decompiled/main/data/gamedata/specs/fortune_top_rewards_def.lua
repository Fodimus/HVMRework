field({
  name = "league",
  type = "key",
  link = "league_def",
  table = "fortune_leagues",
  key = "id"
})
field({
  name = "rewards",
  type = "list",
  spec = "tournament_season_place_rewards_def"
})
