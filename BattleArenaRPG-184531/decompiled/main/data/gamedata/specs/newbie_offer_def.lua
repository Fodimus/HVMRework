field({
  name = "id",
  type = "integer",
  iskey = true
})
field({name = "product_id", type = "number"})
field({
  name = "quantum_count",
  type = "number"
})
field({name = "benefit", type = "number"})
field({
  name = "rewards",
  type = "list",
  spec = "newbie_offer_reward_def"
})
field({name = "enable", type = "boolean"})
