field({
  name = "id",
  iskey = true,
  type = "integer"
})
field({name = "enable", type = "boolean"})
field({name = "donate_id", type = "number"})
field({name = "purchases", type = "number"})
field({
  name = "rewards",
  type = "list",
  spec = "fortune_pass_reward_def"
})
