field({
  name = "id",
  type = "integer",
  iskey = true
})
field({
  name = "chest_type_name",
  type = "key",
  link = "chest_type",
  table = "chest_types",
  key = "type"
})
field({name = "cooldown", type = "number"})
field({name = "disabled", type = "boolean"})
field({
  name = "gold_price",
  type = "list",
  spec = "chest_progress_price_def_def"
})
field({
  name = "gems_price",
  type = "list",
  spec = "chest_progress_price_def_def"
})
field({
  name = "coins_price",
  type = "list",
  spec = "chest_progress_price_def_def"
})
field({
  name = "advanced_price",
  type = "list",
  spec = "chest_progress_price_def_def"
})
