field({
  name = "num",
  type = "integer",
  iskey = true,
  validate = "list_index"
})
field({name = "level", type = "number"})
field({
  name = "list",
  type = "simplelist",
  elementtype = "number"
})
field({name = "max_stars", type = "number"})
