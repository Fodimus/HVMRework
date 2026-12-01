field({
  name = "id",
  type = "integer",
  iskey = true
})
field({
  name = "type",
  type = "string",
  ismultikey = true
})
field({name = "visual", type = "string"})
field({
  name = "animation",
  type = "string",
  optional = true
})
field({
  name = "size",
  type = "simplelist",
  elementtype = "number"
})
field({
  name = "origin",
  type = "simplelist",
  elementtype = "number"
})
