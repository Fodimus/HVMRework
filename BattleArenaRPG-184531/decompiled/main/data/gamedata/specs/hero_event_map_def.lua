field({
  name = "id",
  type = "integer",
  iskey = true
})
field({name = "available", type = "boolean"})
field({name = "with_start", type = "boolean"})
field({
  name = "with_finish",
  type = "boolean"
})
field({
  name = "min_battles",
  type = "number",
  default = 5
})
field({
  name = "max_battles",
  type = "number",
  default = 9
})
field({
  name = "point",
  type = "list",
  spec = "hero_event_map_point_def"
})
field({
  name = "roads",
  type = "generated",
  generated = {
    type = "list",
    spec = "hero_event_road_def"
  }
})
