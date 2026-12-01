field({
  name = "id",
  type = "integer",
  iskey = true
})
field({
  name = "waves",
  type = "number",
  default = 1
})
field({
  name = "time",
  type = "number",
  default = 180
})
field({
  name = "attack_price",
  type = "number",
  default = 1
})
field({name = "coins", type = "number"})
field({name = "coins2", type = "number"})
field({name = "top", type = "number"})
field({
  name = "boss_hp_mod",
  type = "number"
})
field({
  name = "boss_dmg_mod",
  type = "number"
})
field({
  name = "params",
  type = "list",
  spec = "depths_chaos_enemy_param_def"
})
