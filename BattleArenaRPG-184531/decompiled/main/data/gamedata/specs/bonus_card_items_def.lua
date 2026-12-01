field({
  name = "id",
  type = "integer",
  iskey = true
})
field({
  name = "name",
  type = "string",
  iskey = true
})
field({name = "perk_name", type = "string"})
field({name = "action", type = "string"})
field({name = "modifier", type = "number"})
field({
  name = "reward_type",
  type = "enum",
  enum = "extra_reward_type"
})
field({
  name = "reward_amount",
  type = "integer"
})
field({name = "is_factor", type = "boolean"})
