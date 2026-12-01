field({
  name = "id",
  type = "integer",
  iskey = true
})
field({
  name = "tower_id",
  type = "integer",
  ismultikey = true
})
field({name = "stage", type = "integer"})
field({
  name = "hero_start_atk",
  type = "integer"
})
field({
  name = "boss_scale",
  type = "number",
  optional = true,
  default = 0.9
})
field({
  name = "rooms",
  type = "list",
  spec = "minigame_towers_room_def"
})
field({
  name = "chest_type",
  type = "key",
  link = "chest_def",
  table = "chest_types",
  key = "type",
  optional = true
})
