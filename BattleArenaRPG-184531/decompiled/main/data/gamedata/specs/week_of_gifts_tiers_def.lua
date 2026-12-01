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
  key = "id",
  iskey = true
})
field({name = "price_from", type = "number"})
field({name = "price_to", type = "number"})
