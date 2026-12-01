base("base_action_def")
field({
  name = "id",
  type = "integer",
  iskey = true
})
field({name = "name", type = "string"})
field({
  name = "packs",
  type = "list",
  spec = "sale_day_packs_def"
})
