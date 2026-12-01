field({
  name = "id",
  type = "integer",
  iskey = true
})
field({name = "type", type = "string"})
field({
  name = "position",
  type = "simplelist",
  elementtype = "number"
})
field({name = "extra", type = "integer"})
field({
  name = "extra_data",
  type = "string",
  meta = "json"
})
