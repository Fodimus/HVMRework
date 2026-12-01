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
field({
  name = "stone_id",
  type = "key",
  link = "soul_stone",
  table = "items",
  key = "id"
})
