field({
  name = "level_from",
  type = "integer",
  iskey = true
})
field({
  name = "product_id",
  type = "key",
  link = "donate_def",
  table = "donate",
  key = "id"
})
field({name = "stars", type = "integer"})
