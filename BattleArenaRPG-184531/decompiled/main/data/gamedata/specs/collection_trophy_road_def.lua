field({
  name = "id",
  type = "integer",
  iskey = true
})
field({
  name = "progress_target",
  type = "number"
})
field({
  name = "reward_type",
  type = "enum",
  enum = "extra_reward_type",
  default = 1
})
field({name = "reward_id", type = "number"})
field({name = "reward_tag", type = "string"})
field({
  name = "reward_amount",
  type = "number"
})
field({
  name = "reward_variants",
  type = "number"
})
field({name = "is_donate", type = "boolean"})
field({
  name = "is_compensation",
  type = "boolean"
})
