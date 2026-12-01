field({
  name = "opponent_id",
  type = "integer",
  iskey = true
})
field({name = "level_min", type = "number"})
field({name = "level_max", type = "number"})
field({
  name = "type",
  type = "enum",
  enum = "expedition_opponent_type"
})
field({name = "hp_mod", type = "number"})
field({name = "pd_mod", type = "number"})
field({
  name = "expedition_coins",
  type = "number"
})
field({
  name = "chest_type_name",
  type = "key",
  link = "chest_type",
  table = "chest_types",
  key = "type"
})
