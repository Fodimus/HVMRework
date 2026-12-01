field({
  name = "id",
  type = "integer",
  iskey = true
})
field({
  name = "global_season_id",
  type = "number"
})
field({name = "from", type = "number"})
field({name = "to", type = "number"})
field({
  name = "top_rewards_name",
  type = "key",
  link = "top_rewards",
  table = "bastion_top_rewards",
  key = "name",
  ismultikey = true
})
field({
  name = "top_relic_config",
  type = "key",
  link = "top_relic",
  table = "bastion_top_relic",
  key = "name"
})
field({
  name = "road_config",
  type = "key",
  link = "road",
  table = "bastion_roads",
  key = "name",
  ismultikey = true
})
field({
  name = "pass_config",
  type = "key",
  link = "pass",
  table = "bastion_pass",
  key = "name",
  ismultikey = true
})
field({
  name = "reskin",
  type = "string",
  drop_empty = true
})
field({
  name = "relic_skill",
  type = "number"
})
field({
  name = "legend_offer_rewards",
  type = "simplelist",
  elementtype = "number"
})
