field({
  name = "place",
  type = "integer",
  iskey = true
})
field({
  name = "chest_id",
  type = "key",
  link = "chest",
  table = "pair_chests",
  key = "id",
  optional = true
})
field({
  name = "relic_quality",
  type = "number"
})
field({
  name = "relic_stars",
  type = "number"
})
field({
  name = "relic_tags",
  type = "simplelist",
  elementtype = "string",
  optional = true
})
field({
  name = "type",
  type = "enum",
  enum = "reward_type"
})
field({name = "amount", type = "number"})
