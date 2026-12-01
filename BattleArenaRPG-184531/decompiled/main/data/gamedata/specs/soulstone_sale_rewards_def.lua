field({
  name = "id",
  type = "integer",
  iskey = true
})
field({
  name = "hero_type",
  type = "enum",
  enum = "unit_class_type"
})
field({
  name = "tier_id",
  type = "key",
  link = "tier",
  table = "soulstone_sale_tiers",
  key = "id"
})
field({
  name = "rewards",
  type = "list",
  spec = "fortune_pass_reward_def"
})
