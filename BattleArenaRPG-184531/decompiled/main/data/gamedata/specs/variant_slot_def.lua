field({
  name = "id",
  type = "integer",
  iskey = true
})
field({name = "custom", type = "string"})
base("drop_item_def")
field({
  name = "currency",
  type = "enum",
  enum = "currency"
})
field({name = "min_level", type = "number"})
field({name = "max_level", type = "number"})
