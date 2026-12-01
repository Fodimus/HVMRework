field({
  name = "id",
  type = "integer",
  iskey = true
})
field({name = "from", type = "number"})
field({name = "to", type = "number"})
field({
  name = "top_rewards_name",
  type = "key",
  link = "top_rewards",
  table = "titans_arena_top_rewards",
  key = "name"
})
field({
  name = "road_config",
  type = "key",
  link = "road",
  table = "titans_arena_roads",
  key = "name"
})
field({
  name = "pass_config",
  type = "key",
  link = "pass",
  table = "titans_arena_pass",
  key = "name",
  ismultikey = true
})
field({
  name = "titans",
  type = "simplelist",
  elementtype = "number"
})
field({
  name = "bonuses",
  type = "simplelist",
  elementtype = "number"
})
field({
  name = "global_season_id",
  type = "number",
  default = 8
})
field({
  name = "start_titans_restart",
  type = "boolean"
})
