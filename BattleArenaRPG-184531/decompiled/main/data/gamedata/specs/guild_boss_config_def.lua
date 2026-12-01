field({
  name = "id",
  type = "integer",
  iskey = true
})
field({
  name = "boss_id",
  type = "key",
  link = "unit_def",
  table = "units",
  key = "id"
})
field({
  name = "abilities",
  type = "simplelist",
  elementtype = "number"
})
field({name = "background", type = "string"})
field({
  name = "tags",
  type = "simplelist",
  elementtype = "string"
})
