field({
  name = "id",
  type = "integer",
  iskey = true
})
field({name = "parent", type = "integer"})
field({name = "name", type = "string"})
field({name = "slot", type = "string"})
field({name = "class", type = "string"})
field({name = "image", type = "string"})
field({name = "mask", type = "string"})
field({name = "order", type = "number"})
field({
  name = "place_on_top",
  type = "boolean"
})
field({name = "animation", type = "string"})
field({
  name = "unlock_level",
  type = "integer"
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
field({name = "visual", type = "string"})
field({
  name = "on_click",
  type = "string",
  meta = "script"
})
