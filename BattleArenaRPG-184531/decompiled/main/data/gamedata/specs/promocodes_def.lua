field({
  name = "id",
  type = "integer",
  iskey = true
})
field({name = "code", type = "string"})
field({name = "enabled", type = "boolean"})
field({
  name = "rewards",
  type = "list",
  spec = "reward_list_item_def"
})
