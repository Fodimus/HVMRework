field({
  name = "id",
  type = "integer",
  iskey = true
})
field({
  name = "opponent_id",
  type = "integer"
})
field({name = "order", type = "number"})
field({name = "class", type = "string"})
field({name = "name", type = "string"})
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
  name = "image",
  type = "string",
  meta = "image"
})
field({
  name = "mask",
  type = "string",
  meta = "image"
})
field({name = "ol_on_mask", type = "boolean"})
field({
  name = "on_click",
  type = "string",
  meta = "script.inline"
})
