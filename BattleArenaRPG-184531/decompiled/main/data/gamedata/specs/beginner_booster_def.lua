field({
  name = "id",
  type = "integer",
  iskey = true
})
field({
  name = "length",
  type = "number",
  meta = "timeinterval"
})
field({
  name = "product_id",
  type = "key",
  link = "donate",
  table = "donate",
  key = "id"
})
field({
  name = "rewards",
  type = "list",
  spec = "extra_reward_def"
})
