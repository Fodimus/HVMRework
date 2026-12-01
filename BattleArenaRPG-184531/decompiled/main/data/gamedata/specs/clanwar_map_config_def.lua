field({
  name = "id",
  type = "integer",
  iskey = true
})
field({name = "defense", type = "number"})
field({
  name = "protected_by",
  type = "simplelist",
  elementtype = "number"
})
field({
  name = "points_low_min",
  type = "number"
})
field({
  name = "points_low_max",
  type = "number"
})
field({
  name = "points_hight_min",
  type = "number"
})
field({
  name = "points_hight_max",
  type = "number"
})
field({
  name = "boss_points",
  type = "simplelist",
  elementtype = "number"
})
field({
  name = "boss_max_points",
  type = "number"
})
field({
  name = "boss_max_lost_points",
  type = "number",
  default = 100
})
field({
  name = "boss_id",
  type = "key",
  link = "boss_config",
  table = "clanwar_boss_configs",
  key = "id"
})
field({name = "immortal", type = "boolean"})
field({name = "is_titan", type = "boolean"})
