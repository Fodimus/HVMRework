field({
  name = "num",
  type = "integer",
  iskey = true
})
field({
  name = "chest_type_name",
  type = "key",
  link = "chest_type",
  table = "chest_types",
  key = "type"
})
field({
  name = "level_price",
  type = "simplelist",
  elementtype = "number"
})
field({
  name = "currency",
  type = "enum",
  enum = "currency"
})
