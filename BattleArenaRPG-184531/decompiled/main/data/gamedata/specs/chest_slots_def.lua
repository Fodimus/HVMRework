field({
  name = "id",
  type = "integer",
  iskey = true
})
field({
  name = "action",
  type = "string",
  default = nil,
  drop_empty = true
})
field({
  name = "min_quality",
  type = "number"
})
field({
  name = "max_quality",
  type = "number"
})
field({
  name = "min_variants",
  type = "number"
})
field({
  name = "max_variants",
  type = "number"
})
field({
  name = "level_count",
  type = "simplelist",
  elementtype = "number"
})
field({
  name = "play_along",
  type = "simplelist",
  elementtype = "number"
})
field({name = "uniformly", type = "boolean"})
field({
  name = "drop",
  type = "list",
  spec = "chest_drop_def"
})
field({
  name = "drop_list",
  type = "generated",
  generated = {
    type = "drop_list",
    spec = "chest_drop_def"
  }
})
