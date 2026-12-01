field({
  name = "id",
  type = "integer",
  iskey = true,
  validate = "list_index"
})
field({
  name = "rewards",
  type = "list",
  spec = "reward_def"
})
