field({
  name = "var_id",
  type = "integer",
  iskey = true
})
field({name = "min_n", type = "number"})
field({name = "max_n", type = "number"})
field({
  name = "reward_chest",
  type = "key",
  link = "chest_type",
  table = "chest_types",
  key = "type"
})
