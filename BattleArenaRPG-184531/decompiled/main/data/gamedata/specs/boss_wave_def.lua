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
  type = "number"
})
field({
  name = "monsters",
  type = "list",
  spec = "boss_wave_monster_def",
  max_count = 5
})
