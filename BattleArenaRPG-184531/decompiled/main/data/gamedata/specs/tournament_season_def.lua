field({
  name = "id",
  type = "integer",
  iskey = true
})
field({name = "from", type = "number"})
field({name = "to", type = "number"})
field({
  name = "top_rewards_config",
  type = "key",
  link = "top_rewards",
  table = "tournament_top_rewards",
  key = "name"
})
field({
  name = "global_season_id",
  type = "number",
  default = 2
})
field({
  name = "relic_skill",
  type = "number"
})
field({name = "reskin", type = "string"})
field({
  name = "sale_id",
  type = "key",
  link = "sale_def",
  table = "tournament_sales",
  key = "id",
  optional = true
})
field({
  name = "road_config",
  type = "key",
  link = "road",
  table = "tournament_roads",
  key = "name"
})
field({
  name = "tags",
  type = "simplelist",
  elementtype = "string"
})
field({
  name = "tags_mod",
  type = "simplelist",
  elementtype = "number"
})
field({
  name = "legend_offer_rewards",
  type = "simplelist",
  elementtype = "number"
})
