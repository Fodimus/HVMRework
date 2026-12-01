field({
  name = "id",
  type = "integer",
  iskey = true
})
field({name = "group", type = "number"})
field({
  name = "protected_by",
  type = "simplelist",
  elementtype = "number"
})
field({
  name = "generate_config",
  type = "key",
  link = "generate_info",
  table = "titans_map_enemies",
  key = "id"
})
field({
  name = "type",
  type = "enum",
  enum = "titans_map_point_type"
})
field({name = "lock_all", type = "boolean"})
field({
  name = "bg",
  type = "string",
  drop_empty = true
})
field({name = "lable", type = "string"})
