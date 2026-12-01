field({
  name = "id",
  type = "integer",
  iskey = true
})
field({name = "name", type = "string"})
field({name = "scale", type = "number"})
field({name = "order", type = "number"})
field({name = "parent", type = "integer"})
field({name = "slot", type = "string"})
field({name = "class", type = "string"})
field({name = "visual", type = "string"})
field({
  name = "island_id",
  type = "key",
  link = "island",
  table = "islands_enviroment_map",
  key = "id"
})
field({
  name = "unlock_level",
  type = "number"
})
field({
  name = "position",
  type = "struct",
  spec = "position_def"
})
field({
  name = "origin",
  type = "struct",
  spec = "position_def"
})
field({name = "animation", type = "string"})
