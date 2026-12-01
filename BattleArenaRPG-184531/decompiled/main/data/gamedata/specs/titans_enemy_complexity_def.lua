field({
  name = "id",
  type = "integer",
  iskey = true
})
field({
  name = "points_min",
  type = "number",
  default = 10
})
field({
  name = "points_max",
  type = "number",
  default = 100
})
field({
  name = "first_points_bonus",
  type = "number"
})
field({
  name = "hp_mod",
  type = "simplelist",
  elementtype = "number"
})
field({
  name = "dmg_mod",
  type = "simplelist",
  elementtype = "number"
})
field({
  name = "arena_from",
  type = "simplelist",
  elementtype = "number"
})
field({
  name = "arena_to",
  type = "simplelist",
  elementtype = "number"
})
field({
  name = "level_min",
  type = "simplelist",
  elementtype = "number"
})
field({
  name = "level_max",
  type = "simplelist",
  elementtype = "number"
})
field({name = "team_count", type = "number"})
field({
  name = "legend_min",
  type = "simplelist",
  elementtype = "number"
})
field({
  name = "legend_max",
  type = "simplelist",
  elementtype = "number"
})
field({
  name = "unic_min",
  type = "simplelist",
  elementtype = "number"
})
field({
  name = "unic_max",
  type = "simplelist",
  elementtype = "number"
})
field({name = "stars_min", type = "number"})
field({name = "stars_max", type = "number"})
field({name = "pets", type = "boolean"})
field({name = "relic", type = "boolean"})
field({
  name = "relic_max",
  type = "number",
  default = 1
})
field({name = "runes", type = "boolean"})
field({name = "runes_min", type = "number"})
field({name = "runes_max", type = "number"})
field({
  name = "runes_rank",
  type = "simplelist",
  elementtype = "number"
})
field({name = "skins", type = "boolean"})
field({name = "skins_min", type = "number"})
field({name = "skins_max", type = "number"})
field({
  name = "boss_list",
  type = "simplelist",
  elementtype = "number"
})
field({
  name = "rewards",
  type = "simplelist",
  elementtype = "number"
})
field({
  name = "drop_rewards",
  type = "simplelist",
  elementtype = "number"
})
field({
  name = "attacks_price",
  type = "simplelist",
  elementtype = "number"
})
field({
  name = "replay_rewards",
  type = "simplelist",
  elementtype = "number"
})
