field({
  name = "number",
  type = "integer",
  iskey = true
})
field({name = "price", type = "number"})
field({
  name = "reward_type",
  type = "enum",
  enum = "extra_reward_type"
})
field({name = "reward_id", type = "number"})
field({
  name = "reward_amount",
  type = "number"
})
