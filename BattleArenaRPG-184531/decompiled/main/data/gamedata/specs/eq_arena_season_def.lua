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
  table = "eq_arena_top_rewards",
  key = "name"
})
field({
  name = "daily_top_rewards_name",
  type = "key",
  link = "daily_top_rewards",
  table = "eq_arena_daily_top_rewards",
  key = "name"
})
field({
  name = "road_config",
  type = "key",
  link = "road",
  table = "eq_arena_roads",
  key = "name"
})
field({
  name = "heroes",
  type = "simplelist",
  elementtype = "number"
})
field({
  name = "bonuses",
  type = "simplelist",
  elementtype = "number"
})
