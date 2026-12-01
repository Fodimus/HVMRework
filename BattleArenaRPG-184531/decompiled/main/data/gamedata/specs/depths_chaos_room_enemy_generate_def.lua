field({
  name = "id",
  type = "integer",
  iskey = true
})
field({name = "coins", type = "number"})
field({name = "exp_reward", type = "number"})
field({name = "team_exp", type = "number"})
field({
  name = "params",
  type = "list",
  spec = "depths_chaos_room_enemy_param_def"
})
