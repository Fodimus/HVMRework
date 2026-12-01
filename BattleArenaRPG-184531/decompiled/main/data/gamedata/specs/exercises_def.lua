field({
  name = "id",
  type = "integer",
  iskey = true
})
field({
  name = "daily_limit",
  type = "number"
})
field({name = "cd", type = "number"})
field({
  name = "group",
  type = "enum",
  enum = "exercises_group",
  ismultikey = true
})
field({
  name = "ui_rewards",
  type = "simplelist",
  elementtype = "number"
})
field({
  name = "days",
  type = "simplelist",
  elementtype = "boolean"
})
field({
  name = "stages",
  type = "generated",
  generated = {
    type = "list",
    spec = "special_stage_def"
  }
})
