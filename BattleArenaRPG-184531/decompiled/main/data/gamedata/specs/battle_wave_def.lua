field({
  name = "id",
  type = "integer",
  validate = "list_index"
})
field({
  name = "bg",
  type = "string",
  meta = "art.image"
})
field({
  name = "boss_position",
  type = "number",
  default = 0
})
field({
  name = "boss_size_mod",
  type = "number",
  default = 0
})
field({
  name = "boss_hp_mod",
  type = "number",
  default = 0
})
field({
  name = "boss_pd_mod",
  type = "number",
  default = 0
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
  name = "monsters",
  type = "list",
  spec = "battle_wave_monster_def",
  max_count = 5
})
field({
  name = "anim_bg",
  type = "string",
  meta = "art.image"
})
