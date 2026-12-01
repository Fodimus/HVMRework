field({
  name = "day",
  type = "integer",
  iskey = true
})
base("drop_item_def")
field({name = "vip_level", type = "number"})
field({
  name = "reward_type",
  type = "enum",
  enum = "extra_reward_type",
  default = 1
})
field({name = "reward_id", type = "number"})
