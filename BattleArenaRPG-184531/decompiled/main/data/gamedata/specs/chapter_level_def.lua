field({
  name = "level",
  type = "integer",
  iskey = true,
  validate = "list_index"
})
field({
  name = "unlock_level",
  type = "number"
})
field({
  name = "drop",
  type = "list",
  spec = "stage_drop_def"
})
field({
  name = "chest_type",
  type = "key",
  link = "chest_def",
  table = "chest_types",
  key = "type",
  optional = false
})
field({
  name = "stages",
  type = "generated",
  generated = {type = "list", spec = "stage_def"}
})
field({
  name = "required_stage",
  type = "generated",
  generated = {type = "integer"}
})
