field({
  name = "id",
  type = "integer",
  iskey = true,
  validate = "list_index"
})
field({name = "count", type = "number"})
field({
  name = "unlock_level",
  type = "number"
})
field({
  name = "variants",
  type = "list",
  spec = "variant_slot_def"
})
