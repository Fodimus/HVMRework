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
field({name = "level_from", type = "number"})
field({name = "level_to", type = "number"})
field({
  name = "heroes",
  type = "list",
  spec = "boss_recommended_squads_squads_def"
})
