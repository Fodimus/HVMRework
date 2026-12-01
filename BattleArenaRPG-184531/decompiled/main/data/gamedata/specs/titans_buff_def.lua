field({
  name = "id",
  type = "integer",
  iskey = true
})
field({
  name = "buff_id",
  type = "key",
  link = "buff_def",
  table = "buffs",
  key = "id",
  optional = true
})
field({
  name = "arg",
  type = "simplelist",
  elementtype = "number"
})
field({name = "full_value", type = "boolean"})
field({
  name = "fields",
  type = "simplelist",
  elementtype = "string"
})
field({name = "icon", type = "string"})
