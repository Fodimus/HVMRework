field({
  name = "id",
  type = "integer",
  iskey = true,
  validate = "list_index"
})
field({
  name = "drop_type",
  type = "enum",
  enum = "drop_type"
})
field({
  name = "group",
  type = "number",
  default = 0
})
field({
  name = "quality",
  type = "number",
  meta = "item.quality"
})
field({
  name = "count",
  type = "integer",
  default = 1
})
field({name = "currency", type = "string"})
field({name = "price", type = "number"})
field({
  name = "array_price",
  type = "simplelist",
  elementtype = "number"
})
field({name = "available", type = "number"})
field({
  name = "show_priority",
  type = "number"
})
field({
  name = "tag",
  type = "string",
  drop_empty = true
})
