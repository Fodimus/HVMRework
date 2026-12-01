field({
  name = "id",
  type = "integer",
  iskey = true
})
field({
  name = "time_to_open",
  type = "number"
})
field({name = "probe", type = "number"})
field({
  name = "chest_type_name",
  type = "key",
  link = "chest_type",
  table = "chest_types",
  key = "type"
})
field({
  name = "bonus_type_id",
  type = "integer"
})
parent_field({
  name = "drop_list",
  type = "generated",
  generated = {
    type = "drop_list",
    spec = "pvp_arena_chest_types_def"
  }
})
