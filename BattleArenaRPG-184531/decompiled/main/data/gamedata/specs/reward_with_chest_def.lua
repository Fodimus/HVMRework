base("extra_reward_def")
field({
  name = "chest",
  type = "key",
  link = "chest_type",
  table = "chest_types",
  key = "type",
  optional = true
})
