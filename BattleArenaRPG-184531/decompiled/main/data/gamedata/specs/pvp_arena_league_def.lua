field({
  name = "id",
  type = "integer",
  iskey = true
})
field({
  name = "chest_level",
  type = "integer"
})
field({name = "rating_in", type = "number"})
field({name = "rating_out", type = "number"})
field({
  name = "arena_coins",
  type = "number"
})
field({name = "team_exp", type = "number"})
field({
  name = "win_rewards_count",
  type = "integer"
})
field({name = "mp_bonus", type = "number"})
field({
  name = "pvp_arena_hp_mod",
  type = "number",
  default = 2
})
field({
  name = "open_rewards",
  type = "list",
  spec = "reward_def"
})
