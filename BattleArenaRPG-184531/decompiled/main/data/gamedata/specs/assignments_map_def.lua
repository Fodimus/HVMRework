field({
  name = "id",
  type = "integer",
  iskey = true
})
field({name = "place_id", type = "integer"})
field({name = "name", type = "string"})
field({name = "scale", type = "number"})
field({name = "order", type = "number"})
field({name = "class", type = "string"})
field({name = "visual", type = "string"})
field({
  name = "unlock_level",
  type = "number"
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
  name = "image",
  type = "string",
  meta = "image"
})
field({
  name = "image_offset",
  type = "struct",
  spec = "position_def"
})
field({
  name = "on_click",
  type = "string",
  meta = "script.inline"
})
field({name = "add_anim", type = "string"})
field({
  name = "add_anim_offset",
  type = "struct",
  spec = "position_def"
})
field({
  name = "point_offset",
  type = "struct",
  spec = "position_def"
})
