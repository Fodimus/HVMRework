field({
  name = "id",
  iskey = true,
  type = "integer"
})
field({
  name = "lock",
  type = "simplelist",
  elementtype = "number"
})
field({name = "line_type", type = "string"})
field({name = "line_time", type = "number"})
field({name = "person_id", type = "number"})
field({
  name = "person_island",
  type = "number"
})
field({
  name = "person_size_mod",
  type = "number"
})
field({
  name = "person_position",
  type = "simplelist",
  elementtype = "number"
})
field({
  name = "extra_data",
  type = "string",
  meta = "json"
})
field({
  name = "line_quest",
  type = "list",
  spec = "isometric_quest_def"
})
