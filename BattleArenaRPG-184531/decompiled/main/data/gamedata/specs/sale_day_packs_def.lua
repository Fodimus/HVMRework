field({
  name = "donate_id",
  type = "key",
  iskey = true,
  link = "donate",
  table = "donate",
  key = "id"
})
field({
  name = "rewards",
  type = "list",
  spec = "extra_reward_def"
})
