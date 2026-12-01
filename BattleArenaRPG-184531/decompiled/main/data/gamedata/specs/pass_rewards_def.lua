field({
  name = "donate_id",
  iskey = true,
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
