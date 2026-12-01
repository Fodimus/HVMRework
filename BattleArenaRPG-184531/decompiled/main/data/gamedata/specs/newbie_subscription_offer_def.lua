field({
  name = "id",
  type = "integer",
  iskey = true
})
field({name = "product_id", type = "number"})
field({name = "day_count", type = "number"})
field({name = "benefit", type = "number"})
field({
  name = "rewards",
  type = "list",
  spec = "newbie_subscription_reward_def"
})
field({name = "enable", type = "boolean"})
field({
  name = "order",
  type = "number",
  default = 1
})
field({
  name = "card_icon",
  type = "string",
  default = "ng_icon_newbie1"
})
