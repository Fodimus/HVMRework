field({
  name = "group",
  type = "integer",
  iskey = true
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
field({
  name = "count",
  type = "integer",
  default = 1
})
field({
  name = "chest_type",
  type = "string",
  drop_empty = true
})
