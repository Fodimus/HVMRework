field({
  name = "id",
  type = "integer",
  iskey = true
})
field({name = "chapter_id", type = "integer"})
field({
  name = "stars_count",
  type = "integer",
  default = 0
})
field({
  name = "field_id",
  type = "integer",
  ismultikey = true
})
field({
  name = "bg",
  type = "string",
  drop_empty = true
})
