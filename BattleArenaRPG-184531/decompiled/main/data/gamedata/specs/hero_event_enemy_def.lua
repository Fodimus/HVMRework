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
field({name = "top_points", type = "number"})
field({name = "exp", type = "number"})
field({name = "coins", type = "number"})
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
  spec = "hero_event_enemy_param_def"
})
field({
  name = "buffs_drop",
  type = "key",
  link = "buffs_drop_params",
  table = "hero_event_buffs_drop",
  key = "id",
  optional = true
})
field({
  name = "tags_drop",
  type = "key",
  link = "tags_drop_params",
  table = "hero_event_tags_drop",
  key = "id",
  optional = true
})
