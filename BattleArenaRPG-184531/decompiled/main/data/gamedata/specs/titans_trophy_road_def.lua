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
field({
  name = "donate_id",
  type = "key",
  link = "donate",
  table = "donate",
  key = "id",
  optional = true
})
field({
  name = "pass_level",
  type = "string",
  drop_empty = true
})
