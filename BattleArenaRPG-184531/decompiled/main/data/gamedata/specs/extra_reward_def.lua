field({
  name = "type",
  type = "enum",
  enum = "extra_reward_type",
  default = 1
})
field({name = "id", type = "number"})
field({name = "amount", type = "number"})
field({name = "variants", type = "number"})
field({
  name = "tag",
  type = "string",
  optional = true
})
