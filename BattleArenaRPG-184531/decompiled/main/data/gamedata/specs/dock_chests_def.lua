field({
  name = "id",
  type = "integer",
  iskey = true,
  validate = "list_index"
})
field({
  name = "chest_type_name",
  type = "key",
  link = "chest_type",
  table = "chest_types",
  key = "type"
})
field({
  name = "currency",
  type = "enum",
  enum = "currency"
})
field({
  name = "level_price",
  type = "simplelist",
  elementtype = "number"
})
field({
  name = "level_pack_price",
  type = "simplelist",
  elementtype = "number"
})
field({name = "cooldown", type = "number"})
field({
  name = "initial_cooldown",
  type = "number"
})
field({name = "max_in_day", type = "number"})
field({name = "pack_size", type = "number"})
field({name = "disabled", type = "boolean"})
