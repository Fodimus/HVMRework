field({
  name = "num",
  type = "integer",
  iskey = true
})
field({name = "level_from", type = "number"})
field({name = "level_to", type = "number"})
field({name = "arena_from", type = "number"})
field({name = "arena_to", type = "number"})
field({name = "team_count", type = "number"})
field({name = "unic_min", type = "number"})
field({name = "unic_max", type = "number"})
field({name = "legend_min", type = "number"})
field({name = "legend_max", type = "number"})
field({name = "stars_min", type = "number"})
field({name = "stars_max", type = "number"})
field({name = "pets", type = "boolean"})
field({name = "runes", type = "boolean"})
field({name = "runes_min", type = "number"})
field({name = "runes_max", type = "number"})
field({name = "runes_rank", type = "number"})
field({name = "skins", type = "boolean"})
field({name = "skins_min", type = "number"})
field({name = "skins_max", type = "number"})
field({
  name = "hp_mod",
  type = "number",
  default = 100
})
field({
  name = "dmg_mod",
  type = "number",
  default = 100
})
field({
  name = "battle_rewards",
  type = "key",
  link = "battle_win_rewards",
  table = "depths_chaos_battle_rewards",
  key = "id",
  optional = true
})
