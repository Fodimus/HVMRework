field({
  name = "id",
  type = "integer",
  iskey = true
})
field({name = "count", type = "number"})
field({
  name = "chest_id",
  type = "number",
  link = "chest",
  table = "pair_chests",
  key = "id"
})
field({
  name = "rewards",
  type = "list",
  spec = "reward_def"
})
