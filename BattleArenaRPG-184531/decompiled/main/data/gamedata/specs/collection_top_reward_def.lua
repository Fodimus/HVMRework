field({
  name = "league",
  type = "key",
  link = "league_def",
  table = "collection_leagues",
  key = "id"
})
field({
  name = "rewards",
  type = "list",
  spec = "collection_season_place_rewards_def"
})
