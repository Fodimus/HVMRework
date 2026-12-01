field({
  name = "resource_type",
  type = "string",
  iskey = true
})
field({name = "capacity", type = "number"})
field({
  name = "percent",
  type = "number",
  default = 50,
  meta = "percent"
})
field({
  name = "levels",
  type = "list",
  spec = "season_bank_level_def"
})
