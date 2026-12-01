field({
  name = "id",
  type = "integer",
  iskey = true
})
field({
  name = "stars_target",
  type = "number"
})
field({
  name = "reward_type",
  type = "enum",
  enum = "extra_reward_type"
})
field({name = "reward_id", type = "number"})
field({
  name = "reward_chest",
  type = "key",
  link = "chest_type",
  table = "chest_types",
  key = "type",
  optional = true
})
field({
  name = "reward_amount",
  type = "number"
})
field({name = "is_big", type = "boolean"})
field({
  name = "reward_tag",
  type = "string",
  default = "any"
})
