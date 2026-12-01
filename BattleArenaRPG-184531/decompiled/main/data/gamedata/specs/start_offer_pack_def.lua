field({
  name = "id",
  type = "integer",
  iskey = true
})
field({
  name = "donate_id",
  type = "key",
  link = "donate",
  table = "donate",
  key = "id",
  iskey = true
})
field({
  name = "variants",
  type = "list",
  spec = "reward_list_item_def"
})
