field({
  name = "id",
  type = "integer",
  iskey = true,
  validate = "list_index"
})
field({
  name = "rewards",
  type = "list",
  spec = "fortune_pass_reward_def"
})
