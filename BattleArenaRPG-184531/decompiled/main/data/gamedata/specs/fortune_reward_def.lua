field({
  name = "variant",
  type = "integer",
  iskey = true
})
base("extra_reward_def")
field({
  name = "drop_type",
  type = "enum",
  enum = "drop_type",
  optional = true
})
field({
  name = "quality",
  type = "number",
  meta = "item.quality"
})
field({name = "bonus_id", type = "number"})
