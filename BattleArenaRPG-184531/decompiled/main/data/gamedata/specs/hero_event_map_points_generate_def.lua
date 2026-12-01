field({
  name = "id",
  type = "integer",
  iskey = true
})
field({
  name = "type",
  type = "string",
  ismultikey = true
})
field({
  name = "level",
  type = "list",
  spec = "hero_event_map_point_generate_def"
})
