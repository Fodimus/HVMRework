field({
  name = "id",
  type = "integer",
  iskey = true
})
field({name = "image", type = "string"})
field({
  name = "origin",
  type = "struct",
  spec = "position_def"
})
field({
  name = "position",
  type = "struct",
  spec = "position_def"
})
field({name = "visual", type = "string"})
