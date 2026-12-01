field({
  name = "id",
  type = "integer",
  iskey = true
})
field({
  name = "item_id",
  type = "key",
  link = "item_def",
  table = "items",
  key = "id"
})
field({
  name = "amount",
  type = "number",
  default = 1
})
