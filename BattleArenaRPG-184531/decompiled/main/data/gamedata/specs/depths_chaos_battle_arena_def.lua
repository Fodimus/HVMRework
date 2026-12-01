field({
  name = "id",
  type = "integer",
  iskey = true
})
field({name = "waves", type = "number"})
field({name = "mobs", type = "number"})
field({
  name = "buff_quality",
  type = "number"
})
field({
  name = "chest",
  type = "key",
  link = "chest_type",
  table = "chest_types",
  key = "type"
})
