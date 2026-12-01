field({
  name = "id",
  iskey = true,
  type = "key",
  link = "skin",
  table = "skins",
  key = "id"
})
field({
  name = "currency",
  type = "enum",
  enum = "currency"
})
field({name = "price", type = "integer"})
