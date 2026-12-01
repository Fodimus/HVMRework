field({
  name = "id",
  type = "integer",
  iskey = true
})
field({
  name = "social",
  type = "string",
  default = "mailru"
})
field({name = "social_id", type = "number"})
field({name = "name", type = "string"})
field({
  name = "max_used",
  type = "number",
  default = 1
})
field({name = "start_at", type = "number"})
field({name = "end_at", type = "number"})
field({
  name = "rewards",
  type = "list",
  spec = "level_reward_def"
})
field({
  name = "chest_type",
  type = "key",
  link = "chest",
  table = "chest_types",
  key = "type",
  optional = true
})
field({
  name = "chest_amount",
  type = "integer"
})
field({
  name = "pair_chest_id",
  type = "key",
  link = "pair_chest",
  table = "pair_chests",
  key = "id",
  optional = true
})
