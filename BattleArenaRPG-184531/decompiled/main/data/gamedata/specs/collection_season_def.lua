field({
  name = "id",
  type = "integer",
  iskey = true
})
field({name = "from", type = "number"})
field({name = "to", type = "number"})
field({
  name = "type",
  type = "string",
  drop_empty = true
})
field({
  name = "rewards_name",
  type = "key",
  link = "top_rewards",
  table = "collection_top_rewards",
  key = "name",
  ismultikey = true
})
field({
  name = "pass_config",
  type = "key",
  link = "pass",
  table = "collection_pass",
  key = "name",
  ismultikey = true
})
field({
  name = "road_config",
  type = "key",
  link = "road",
  table = "collection_roads",
  key = "name",
  ismultikey = true
})
field({
  name = "chest_config",
  type = "key",
  link = "chest",
  table = "collection_chests",
  key = "name",
  ismultikey = true
})
field({
  name = "complete_rewards_config",
  type = "key",
  link = "complete_rewards",
  table = "collection_complete_rewards",
  key = "name",
  ismultikey = true
})
field({
  name = "reskin",
  type = "string",
  drop_empty = true
})
field({
  name = "trophy_reskin",
  type = "string",
  drop_empty = true
})
field({
  name = "card_reskin",
  type = "string",
  drop_empty = true
})
field({
  name = "pass_reskin",
  type = "string",
  drop_empty = true
})
field({
  name = "action_icon",
  type = "string",
  drop_empty = true
})
field({
  name = "collections",
  type = "simplelist",
  elementtype = "number"
})
field({
  name = "chest_reskin",
  type = "string",
  drop_empty = true
})
field({
  name = "legend_offer_rewards",
  type = "simplelist",
  elementtype = "number"
})
