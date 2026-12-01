field({name = "id", type = "number"})
field({
  name = "type",
  type = "enum",
  enum = "extra_reward_type",
  default = 1
})
field({
  name = "amount",
  type = "number",
  meta = "amount",
  default = 1
})
