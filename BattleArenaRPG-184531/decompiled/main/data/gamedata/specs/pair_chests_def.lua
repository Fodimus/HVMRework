field({
  name = "id",
  type = "integer",
  iskey = true
})
field({
  name = "product_id",
  type = "key",
  link = "product",
  table = "donate",
  key = "id",
  optional = true
})
field({
  name = "month_count",
  type = "number"
})
field({name = "play_along", type = "boolean"})
field({
  name = "play_hero_id",
  type = "number"
})
field({
  name = "type",
  type = "string",
  ismultikey = true
})
field({
  name = "level",
  type = "list",
  spec = "pair_chests_levels_def"
})
field({name = "legend", type = "boolean"})
field({
  name = "pet",
  type = "boolean",
  default = false
})
field({
  name = "titan",
  type = "boolean",
  default = false
})
