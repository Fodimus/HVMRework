field({
  name = "id",
  type = "integer",
  iskey = true
})
field({
  name = "chest_type_name",
  type = "string",
  ismultikey = true
})
field({
  name = "currency",
  type = "enum",
  enum = "currency"
})
field({
  name = "purchases",
  type = "list",
  spec = "progressive_level_price_def"
})
