field({
  name = "id",
  type = "integer",
  iskey = true
})
field({name = "icon", type = "string"})
field({
  name = "progress_type",
  type = "string"
})
field({
  name = "progress_data",
  type = "simplelist",
  elementtype = "number"
})
field({
  name = "variants",
  type = "list",
  spec = "season_quest_variant_def"
})
