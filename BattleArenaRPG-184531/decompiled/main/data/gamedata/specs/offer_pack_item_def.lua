field({
  name = "id",
  type = "integer",
  iskey = true
})
field({
  name = "action_name",
  type = "string",
  ismultikey = true
})
field({
  name = "available_purchase_count",
  type = "number"
})
field({
  name = "rewards",
  type = "list",
  spec = "extra_reward_def"
})
field({
  name = "converter_stones",
  type = "number"
})
field({
  name = "special_rewards",
  type = "list",
  spec = "offer_pack_reward_def"
})
