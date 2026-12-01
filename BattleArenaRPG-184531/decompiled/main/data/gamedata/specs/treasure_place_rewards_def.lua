field({
  name = "place",
  type = "integer",
  iskey = true
})
field({
  name = "chest_id",
  type = "key",
  link = "chest",
  table = "pair_chests",
  key = "id",
  optional = true
})
field({
  name = "rewards",
  type = "list",
  spec = "extra_reward_def"
})
