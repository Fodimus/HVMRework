field({
  name = "num",
  type = "integer",
  iskey = true,
  validate = "list_index"
})
field({name = "is_hero", type = "boolean"})
field({
  name = "unit_id",
  type = "key",
  link = "unit_def",
  table = "units",
  key = "id"
})
field({
  name = "opponent_id",
  type = "generated",
  generated = {type = "integer"}
})
