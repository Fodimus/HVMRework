field({
  name = "id",
  type = "integer",
  iskey = true
})
field({
  name = "name",
  type = "string",
  iskey = true
})
field({name = "action", type = "string"})
field({
  name = "levels",
  type = "list",
  spec = "perk_level_def"
})
field({name = "icon", type = "string"})
field({name = "hidden", type = "boolean"})
