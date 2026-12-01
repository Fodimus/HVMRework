field({
  name = "num",
  type = "integer",
  iskey = true,
  validate = "list_index"
})
field({
  name = "stone_id",
  type = "key",
  link = "soul_stone",
  table = "items",
  key = "id"
})
field({
  name = "donate_id",
  type = "key",
  link = "donate",
  table = "donate",
  key = "id"
})
field({
  name = "stone_amount",
  type = "integer"
})
field({
  name = "fragment_amount",
  type = "integer"
})
field({name = "benefit", type = "integer"})
field({
  name = "gems_amount",
  type = "integer"
})
