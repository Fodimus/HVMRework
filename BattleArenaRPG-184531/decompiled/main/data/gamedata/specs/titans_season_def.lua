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
  table = "titans_top_rewards",
  key = "name"
})
field({
  name = "road_config",
  type = "key",
  link = "road",
  table = "titans_roads",
  key = "name"
})
field({
  name = "pass_config",
  type = "key",
  link = "pass",
  table = "titans_pass",
  key = "name",
  ismultikey = true
})
field({
  name = "complexity_road_config",
  type = "key",
  link = "complexity_roads",
  table = "titans_complexity_roads",
  key = "name",
  drop_empty = true,
  optional = true
})
field({name = "boss_id", type = "number"})
field({
  name = "buffs",
  type = "simplelist",
  elementtype = "number"
})
field({
  name = "debuffs",
  type = "simplelist",
  elementtype = "number"
})
field({
  name = "relic_skill",
  type = "number"
})
field({
  name = "top_relic_config",
  type = "key",
  link = "top_relic",
  table = "titans_top_relic",
  key = "name"
})
