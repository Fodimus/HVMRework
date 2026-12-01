field({
  name = "id",
  type = "integer",
  iskey = true,
  validate = "list_index"
})
field({
  name = "product_id",
  type = "key",
  link = "donate",
  table = "donate",
  key = "id"
})
field({
  name = "reward_id",
  type = "key",
  link = "rewards",
  table = "repeat_legend_packs_rewards",
  key = "id"
})
