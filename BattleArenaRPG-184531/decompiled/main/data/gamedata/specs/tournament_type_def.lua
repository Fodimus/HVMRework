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
field({name = "join_cost", type = "integer"})
field({name = "is_hidden", type = "boolean"})
field({
  name = "speed_modifier",
  type = "integer"
})
field({
  name = "bonus_chest_amount",
  type = "integer"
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
