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
field({
  name = "count",
  type = "number",
  default = 1
})
field({
  name = "filters",
  type = "simplelist",
  elementtype = "string",
  meta = "drop.filter"
})
