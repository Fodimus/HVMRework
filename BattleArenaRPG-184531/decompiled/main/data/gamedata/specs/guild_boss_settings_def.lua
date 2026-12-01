field({
  name = "boss_max_level",
  type = "number"
})
field({name = "reset_time", type = "number"})
field({
  name = "battle_join_price",
  type = "number"
})
field({
  name = "battle_length",
  type = "number"
})
field({
  name = "hero_hp_mod",
  type = "number"
})
field({
  name = "positive_tags_value",
  type = "number",
  default = 50
})
field({
  name = "negative_tags_value",
  type = "number",
  default = 50
})
field({
  name = "attackpoints_add_cd",
  type = "number",
  meta = "time.interval",
  default = 3600
})
field({
  name = "max_attackpoints",
  type = "number",
  default = 10
})
field({
  name = "attackpoints_purchase_count",
  type = "number",
  default = 15
})
field({
  name = "boss_chest_active_time",
  type = "number",
  meta = "time.interval",
  default = 345600
})
field({
  name = "result_calculate_timeout",
  type = "number",
  meta = "time.interval"
})
