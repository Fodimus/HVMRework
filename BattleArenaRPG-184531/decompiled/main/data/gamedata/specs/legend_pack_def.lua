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
  name = "soul_stone_id",
  type = "key",
  link = "item_def",
  table = "items",
  key = "id"
})
field({
  name = "soul_stone_amount",
  type = "number"
})
field({name = "skin_id", type = "number"})
field({name = "gems", type = "number"})
