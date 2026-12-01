field({
  name = "id",
  type = "integer",
  iskey = true,
  validate = "list_index"
})
field({
  name = "donate_id",
  type = "key",
  link = "donate",
  table = "donate",
  key = "id",
  optional = true
})
field({
  name = "type",
  type = "enum",
  enum = "skin_types"
})
field({name = "skin_coins", type = "number"})
