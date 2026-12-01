field({
  name = "id",
  type = "integer",
  iskey = true
})
field({
  name = "donate_id",
  iskey = true,
  type = "key",
  link = "donate",
  table = "donate",
  key = "id"
})
field({
  name = "variants",
  type = "list",
  spec = "reward_list_item_def"
})
