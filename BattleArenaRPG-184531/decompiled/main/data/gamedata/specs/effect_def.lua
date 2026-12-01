field({
  name = "name",
  type = "string",
  iskey = true
})
field({name = "shader", type = "string"})
field({
  name = "animations",
  type = "list",
  spec = "effect_animation_def"
})
field({
  name = "sound",
  type = "struct",
  fields = {
    {name = "name", type = "string"},
    {name = "volume", type = "number"}
  }
})
