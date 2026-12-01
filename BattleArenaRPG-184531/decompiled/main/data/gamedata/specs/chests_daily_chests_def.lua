field({
  name = "chest_id",
  type = "integer",
  iskey = true
})
field({
  name = "chest_type_name",
  type = "key",
  link = "chest_type",
  table = "chest_types",
  key = "type"
})
field({
  name = "progress_target",
  type = "number"
})
