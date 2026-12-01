field({
  name = "id",
  type = "integer",
  iskey = true
})
field({
  name = "max_h_level",
  type = "number"
})
field({
  name = "equip_avail",
  type = "boolean"
})
field({name = "mp_bonus", type = "number"})
field({name = "hp_bonus", type = "number"})
field({
  name = "team_exp",
  type = "number",
  default = 10
})
field({name = "min_units", type = "number"})
field({
  name = "max_bot_units",
  type = "number"
})
field({name = "rating", type = "number"})
field({
  name = "bot_stars_min",
  type = "number"
})
field({
  name = "bot_stars_max",
  type = "number"
})
field({
  name = "win_raiting",
  type = "number",
  default = 0
})
field({
  name = "loose_rating",
  type = "number",
  default = 0
})
field({
  name = "rewards",
  type = "list",
  spec = "fortune_pass_reward_def"
})
field({name = "rune_avail", type = "boolean"})
