field({
  name = "level_id",
  type = "integer",
  iskey = true
})
field({
  name = "donate_id",
  type = "key",
  link = "donate",
  table = "donate",
  key = "id",
  ismultikey = true
})
field({
  name = "variants",
  type = "list",
  spec = "diamond_fund_reward_def"
})
