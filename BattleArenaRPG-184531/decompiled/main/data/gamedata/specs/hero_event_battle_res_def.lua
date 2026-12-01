field({
  name = "id",
  type = "integer",
  iskey = true
})
field({
  name = "type",
  type = "enum",
  enum = "extra_reward_type",
  default = 1
})
field({name = "amount", type = "number"})
