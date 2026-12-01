field({
  name = "id",
  type = "integer",
  iskey = true
})
field({
  name = "donate_id",
  type = "key",
  link = "donate",
  table = "donate",
  key = "id"
})
field({
  name = "rewards",
  type = "list",
  spec = "fortune_pass_reward_def"
})
