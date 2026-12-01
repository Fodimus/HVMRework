field({
  name = "battle_time",
  type = "number",
  default = 180
})
field({
  name = "unit_min_level",
  type = "number",
  default = 40
})
field({
  name = "hero_hp_mod",
  type = "number",
  default = 2
})
field({
  name = "tag_positive_mod",
  type = "number",
  default = 60
})
field({
  name = "tag_negative_mod",
  type = "number",
  default = 60
})
field({
  name = "map_reward_type",
  type = "enum",
  enum = "extra_reward_type",
  default = 0
})
field({
  name = "map_reward_amount",
  type = "number"
})
field({
  name = "reset_time",
  type = "number",
  default = 0
})
field({name = "battle_bg", type = "string"})
field({
  name = "difficulties_count",
  type = "number"
})
field({
  name = "mana_convert_ratio",
  type = "number"
})
field({
  name = "reset_cost",
  type = "simplelist",
  elementtype = "number"
})
