field({
  name = "id",
  type = "integer",
  iskey = true
})
field({name = "type", type = "string"})
field({name = "coins_icon", type = "string"})
field({
  name = "compensation_coef",
  type = "number"
})
field({
  name = "compensation_type",
  type = "enum",
  enum = "reward_type"
})
field({
  name = "progress_chest",
  type = "key",
  link = "chest_variant",
  table = "fortune_progress_chest",
  key = "id"
})
field({
  name = "rewards",
  type = "list",
  spec = "fortune_reward_def"
})
field({
  name = "unique_rewards",
  type = "list",
  spec = "fortune_reward_def"
})
