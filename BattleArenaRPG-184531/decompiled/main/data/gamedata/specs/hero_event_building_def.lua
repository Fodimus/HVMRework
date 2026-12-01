field({
  name = "id",
  type = "integer",
  iskey = true
})
field({name = "point_line", type = "integer"})
field({
  name = "point_level",
  type = "integer"
})
field({name = "name", type = "string"})
field({name = "order", type = "number"})
field({name = "class", type = "string"})
field({name = "visual", type = "string"})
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
field({
  name = "on_click",
  type = "string",
  meta = "script.inline"
})
