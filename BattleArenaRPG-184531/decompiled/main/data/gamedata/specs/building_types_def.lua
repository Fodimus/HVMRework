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
field({name = "class", type = "string"})
field({name = "visual", type = "string"})
field({
  name = "image",
  type = "string",
  meta = "image"
})
field({
  name = "icon",
  type = "string",
  meta = "image"
})
field({name = "animation", type = "string"})
field({
  name = "mask",
  type = "string",
  meta = "image"
})
field({
  name = "mask_offset",
  type = "struct",
  spec = "position_def"
})
field({name = "ol_on_mask", type = "boolean"})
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
field({name = "order", type = "number"})
field({name = "dynamic", type = "boolean"})
field({
  name = "unlock",
  type = "simplelist",
  elementtype = "string"
})
field({
  name = "on_click",
  type = "string",
  meta = "script.inline"
})
field({
  name = "is_environment",
  type = "boolean"
})
field({
  name = "exercises_group",
  type = "number"
})
field({name = "category", type = "string"})
field({name = "scale", type = "number"})
field({
  name = "delay_position",
  type = "struct",
  spec = "position_def"
})
