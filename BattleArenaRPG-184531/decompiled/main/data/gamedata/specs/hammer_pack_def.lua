field({
  name = "id",
  type = "integer",
  iskey = true
})
field({
  name = "available_purchase_count",
  type = "number"
})
field({
  name = "rewards",
  type = "list",
  spec = "reward_def"
})
