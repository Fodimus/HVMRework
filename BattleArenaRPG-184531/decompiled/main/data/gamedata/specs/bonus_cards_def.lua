field({
  name = "id",
  type = "integer",
  iskey = true
})
field({name = "show_id", type = "integer"})
field({name = "disabled", type = "boolean"})
field({name = "level", type = "integer"})
field({
  name = "donate_id",
  type = "key",
  link = "donate",
  table = "donate",
  key = "id",
  iskey = true
})
field({name = "days", type = "integer"})
field({name = "icon", type = "string"})
field({
  name = "items",
  type = "simplelist",
  elementtype = "number"
})
field({
  name = "length",
  type = "generated",
  generated = {type = "integer"}
})
