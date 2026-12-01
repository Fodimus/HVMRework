field({
  name = "id",
  type = "integer",
  iskey = true
})
field({
  name = "rating_target",
  type = "number"
})
field({
  name = "generate_type",
  type = "enum",
  enum = "trophy_road_reward_type"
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
field({
  name = "reward_extra",
  type = "boolean"
})
field({
  name = "reward_tag",
  type = "string",
  default = "any"
})
field({
  name = "arena",
  type = "generated",
  generated = {type = "integer"}
})
