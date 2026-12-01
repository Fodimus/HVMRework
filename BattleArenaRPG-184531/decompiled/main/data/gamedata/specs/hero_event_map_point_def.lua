field({
  name = "id",
  type = "integer",
  iskey = true
})
field({
  name = "protected_by",
  type = "simplelist",
  elementtype = "number"
})
field({name = "line", type = "number"})
field({name = "level", type = "number"})
field({
  name = "fix_type",
  type = "string",
  drop_empty = true
})
field({
  name = "go_to",
  type = "generated",
  generated = {type = "simplelist", elementtype = "number"}
})
