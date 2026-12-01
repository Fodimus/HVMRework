field({
  name = "id",
  type = "integer",
  iskey = true
})
field({
  name = "product_id",
  type = "key",
  link = "donate",
  table = "donate",
  key = "id",
  optional = true
})
field({
  name = "rewards",
  type = "list",
  spec = "reward_with_chest_def"
})
field({
  name = "skip_platforms",
  type = "simplelist",
  elementtype = "string"
})
