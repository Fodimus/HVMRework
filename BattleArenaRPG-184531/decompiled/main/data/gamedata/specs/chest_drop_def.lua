field({
  name = "drop_id",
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
  name = "quality",
  type = "number",
  meta = "item.quality"
})
field({name = "probe", type = "integer"})
field({
  name = "filters",
  type = "simplelist",
  elementtype = "string",
  meta = "drop.filter"
})
field({
  name = "count",
  type = "integer",
  default = 1
})
