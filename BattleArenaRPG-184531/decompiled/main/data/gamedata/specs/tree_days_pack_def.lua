field({
  name = "id",
  type = "integer",
  key = "id",
  iskey = true
})
field({
  name = "donate_unlock",
  type = "number"
})
field({
  name = "variants",
  type = "list",
  spec = "reward_list_item_def"
})
