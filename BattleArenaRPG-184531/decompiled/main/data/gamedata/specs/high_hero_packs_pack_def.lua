field({
  name = "id",
  type = "integer",
  iskey = true
})
field({
  name = "donate_id",
  type = "key",
  link = "donate",
  table = "donate",
  key = "id"
})
field({name = "item_count", type = "number"})
field({
  name = "skillpoints_count",
  type = "number"
})
