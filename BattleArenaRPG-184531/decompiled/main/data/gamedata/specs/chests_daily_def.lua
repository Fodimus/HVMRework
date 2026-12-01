field({
  name = "id",
  type = "integer",
  iskey = true
})
field({name = "min_level", type = "number"})
field({
  name = "chests",
  type = "list",
  spec = "chests_daily_chests_def"
})
