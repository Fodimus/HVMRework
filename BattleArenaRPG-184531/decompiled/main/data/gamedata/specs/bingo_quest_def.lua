field({
  name = "id",
  type = "integer",
  iskey = true
})
field({name = "icon", type = "string"})
field({
  name = "quest_category",
  type = "string"
})
field({
  name = "disabled",
  type = "boolean",
  default = false
})
field({
  name = "progress_type",
  type = "string"
})
field({
  name = "difficulty",
  type = "list",
  spec = "bingo_difficulty_def"
})
