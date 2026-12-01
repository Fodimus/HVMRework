field({
  name = "opponent_id",
  type = "integer",
  iskey = true,
  validate = "list_index"
})
field({name = "is_clon", type = "boolean"})
field({
  name = "opponent_team_power_from",
  type = "number"
})
field({
  name = "opponent_team_power_to",
  type = "number"
})
field({
  name = "hp_mod",
  type = "number",
  default = 100
})
field({
  name = "pd_mod",
  type = "number",
  default = 100
})
field({
  name = "chest_type_name",
  type = "key",
  link = "chest_type",
  table = "chest_types",
  key = "type"
})
