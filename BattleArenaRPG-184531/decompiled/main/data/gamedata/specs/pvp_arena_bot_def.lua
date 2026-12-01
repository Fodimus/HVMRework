field({
  name = "id",
  type = "integer",
  iskey = true
})
field({
  name = "name",
  type = "string",
  meta = "localization.key"
})
field({name = "level", type = "number"})
field({name = "avatar", type = "string"})
field({
  name = "heroes",
  type = "list",
  spec = "battle_bot_unit_def",
  max_count = 5
})
