field({
  name = "num",
  type = "integer",
  iskey = true,
  validate = "list_index"
})
field({
  name = "donate_id",
  type = "key",
  link = "donate",
  table = "donate",
  key = "id",
  optional = true
})
base("extra_reward_def")
