field({
  name = "id",
  type = "integer",
  iskey = true
})
field({name = "card_id", type = "integer"})
field({name = "up_level", type = "integer"})
field({
  name = "donate_id",
  type = "key",
  link = "donate",
  table = "donate",
  key = "id",
  iskey = true
})
field({
  name = "items",
  type = "simplelist",
  elementtype = "number"
})
field({
  name = "bonus_items",
  type = "simplelist",
  elementtype = "number"
})
field({
  name = "bonuses",
  type = "simplelist",
  elementtype = "number"
})
