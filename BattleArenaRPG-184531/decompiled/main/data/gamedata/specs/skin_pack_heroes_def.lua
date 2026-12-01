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
  key = "id"
})
field({
  name = "item_id",
  type = "key",
  link = "skin",
  table = "skins",
  key = "id"
})
field({name = "sign_chaos", type = "integer"})
field({name = "sign_order", type = "integer"})
field({
  name = "sign_nature",
  type = "integer"
})
field({
  name = "sign_darkness",
  type = "integer"
})
field({name = "sign_soul", type = "integer"})
