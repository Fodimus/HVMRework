field({
  name = "num",
  type = "integer",
  iskey = true,
  validate = "list_index"
})
field({
  name = "chest_type_name",
  type = "key",
  link = "chest_type",
  table = "chest_types",
  key = "type"
})
field({
  name = "target_wins",
  type = "number"
})
