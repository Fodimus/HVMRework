field({
  name = "id",
  type = "integer",
  iskey = true
})
field({
  name = "boss_id",
  type = "key",
  link = "boss",
  table = "bosses",
  key = "id",
  ismultikey = true
})
field({
  name = "energy_cost",
  type = "number"
})
field({name = "level", type = "integer"})
field({
  name = "waves",
  type = "list",
  spec = "boss_wave_def",
  max_count = 3
})
field({name = "heroes_exp", type = "number"})
field({name = "boss_money", type = "number"})
field({
  name = "chest_type_name",
  type = "key",
  link = "chest",
  table = "chest_types",
  key = "type"
})
field({
  name = "first_chest_type_name",
  type = "key",
  link = "first_chest",
  table = "chest_types",
  key = "type"
})
