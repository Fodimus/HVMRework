field({
  name = "id",
  type = "integer",
  iskey = true
})
field({name = "name", type = "string"})
field({
  name = "from",
  type = "number",
  meta = "datetime"
})
field({
  name = "chest_id",
  type = "key",
  link = "chest",
  table = "pair_chests",
  key = "id"
})
field({
  name = "league_from",
  type = "key",
  link = "league",
  table = "pvp_arena_leagues",
  key = "id"
})
field({
  name = "perform_reset",
  type = "boolean"
})
field({name = "timeless", type = "boolean"})
