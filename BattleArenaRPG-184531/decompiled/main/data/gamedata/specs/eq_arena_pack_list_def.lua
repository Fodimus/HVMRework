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
field({name = "is_legend", type = "boolean"})
field({name = "stone", type = "number"})
field({name = "attack", type = "number"})
