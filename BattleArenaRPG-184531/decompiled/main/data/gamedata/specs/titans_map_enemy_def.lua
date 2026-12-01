field({
  name = "id",
  type = "integer",
  iskey = true
})
field({
  name = "waves",
  type = "number",
  default = 1
})
field({
  name = "time",
  type = "number",
  default = 180
})
field({
  name = "bg",
  type = "string",
  drop_empty = true
})
field({name = "replay", type = "boolean"})
field({
  name = "complexity",
  type = "list",
  spec = "titans_enemy_complexity_def"
})
