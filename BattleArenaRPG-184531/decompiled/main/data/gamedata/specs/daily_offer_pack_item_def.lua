field({
  name = "pack_id",
  type = "integer",
  iskey = true
})
field({
  name = "action_name",
  type = "string"
})
field({
  name = "id",
  type = "key",
  link = "donate",
  table = "donate",
  key = "id"
})
field({
  name = "available_purchase_count",
  type = "number"
})
field({
  name = "converter_stones",
  type = "number"
})
field({
  name = "rewards",
  type = "list",
  spec = "reward_def"
})
field({
  name = "special_rewards",
  type = "list",
  spec = "offer_pack_reward_def"
})
