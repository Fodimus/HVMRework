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
  key = "id"
})
field({name = "day_count", type = "number"})
field({name = "benefit", type = "number"})
field({name = "stars", type = "number"})
field({
  name = "rewards",
  type = "list",
  spec = "newbie_alternate_subscription_reward_def"
})
