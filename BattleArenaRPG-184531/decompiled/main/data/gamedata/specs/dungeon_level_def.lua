field({
  name = "level_from",
  type = "integer",
  iskey = true
})
field({
  name = "opp_teams",
  type = "simplelist",
  elementtype = "number"
})
field({
  name = "opp_level_from",
  type = "integer"
})
field({
  name = "opp_level_to",
  type = "integer"
})
field({
  name = "opp_star_from",
  type = "integer"
})
field({
  name = "opp_star_to",
  type = "integer"
})
field({
  name = "hp_mod",
  type = "number",
  default = 0
})
field({
  name = "pd_mod",
  type = "number",
  default = 0
})
field({
  name = "boss_step",
  type = "integer",
  default = 5
})
field({
  name = "energy_cost",
  type = "integer"
})
field({
  name = "coins_reward",
  type = "integer"
})
field({
  name = "chest_price",
  type = "simplelist",
  elementtype = "number"
})
field({
  name = "rewards",
  type = "list",
  spec = "dungeon_level_reward_def"
})
field({
  name = "level_to",
  type = "generated",
  generated = {type = "integer"}
})
field({
  name = "exercise_action_function",
  type = "string",
  drop_empty = true
})
field({
  name = "exercise_action_param",
  type = "string",
  drop_empty = true
})
