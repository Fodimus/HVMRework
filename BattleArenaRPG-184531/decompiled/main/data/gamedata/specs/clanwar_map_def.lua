field({
  name = "id",
  type = "integer",
  iskey = true
})
field({name = "class", type = "string"})
field({name = "visual", type = "string"})
field({name = "animation", type = "string"})
field({
  name = "animation_postf",
  type = "string"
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
field({
  name = "battle_bage_x",
  type = "number",
  default = 0
})
field({
  name = "battle_bage_y",
  type = "number",
  default = 0
})
field({
  name = "battle_bage_scale",
  type = "number",
  default = 0.5
})
field({name = "start_time", type = "number"})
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
field({name = "dynamic", type = "boolean"})
field({name = "order", type = "number"})
