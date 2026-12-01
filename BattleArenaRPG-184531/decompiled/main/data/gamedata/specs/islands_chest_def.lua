field({
  name = "id",
  type = "integer",
  iskey = true
})
field({name = "level_from", type = "number"})
field({name = "level_to", type = "number"})
field({
  name = "variants",
  type = "list",
  spec = "islands_chest_variant_def"
})
