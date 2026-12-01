field({
  name = "id",
  type = "integer",
  iskey = true,
  validate = "list_index"
})
field({name = "league", type = "number"})
field({
  name = "units",
  type = "simplelist",
  elementtype = "number"
})
