field({
  name = "id",
  type = "integer",
  iskey = true,
  validate = "list_index"
})
field({
  name = "level_pairs",
  type = "simplelist",
  elementtype = "number"
})
field({
  name = "quantums",
  type = "simplelist",
  elementtype = "number"
})
field({
  name = "play_along_pairs",
  type = "simplelist",
  elementtype = "number"
})
