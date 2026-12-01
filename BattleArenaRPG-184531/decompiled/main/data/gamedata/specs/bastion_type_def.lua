field({
  name = "id",
  type = "integer",
  iskey = true
})
field({
  name = "type",
  type = "string",
  iskey = true
})
field({name = "join_type", type = "string"})
field({name = "join_cost", type = "integer"})
field({
  name = "multiplicator",
  type = "integer",
  default = 1
})
field({
  name = "battle_rewards",
  type = "list",
  spec = "tournament_battle_def"
})
field({
  name = "final_rewards",
  type = "list",
  spec = "tournament_place_def"
})
field({name = "need_pass", type = "boolean"})
field({
  name = "need_champion_pass",
  type = "boolean"
})
