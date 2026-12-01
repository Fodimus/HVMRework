field({
  name = "level",
  type = "integer",
  iskey = true
})
field({
  name = "arena_level",
  type = "number"
})
field({
  name = "min_quality",
  type = "integer",
  meta = "item.quality"
})
field({
  name = "max_quality",
  type = "integer",
  meta = "item.quality"
})
field({
  name = "first_limit",
  type = "integer"
})
field({
  name = "limit_quality",
  type = "integer",
  meta = "item.quality"
})
field({name = "exp", type = "integer"})
field({
  name = "time",
  type = "integer",
  meta = "time.period"
})
field({name = "cost", type = "integer"})
field({
  name = "slots",
  type = "list",
  spec = "relic_cube_slot_def"
})
field({
  name = "slots_list",
  type = "generated",
  generated = {
    type = "drop_list",
    spec = "relic_cube_slot_def"
  }
})
