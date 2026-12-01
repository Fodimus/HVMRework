field({
  name = "id",
  type = "integer",
  iskey = true
})
field({
  name = "levels",
  type = "list",
  spec = "chapter_level_def"
})
field({
  name = "unlocks",
  type = "simplelist",
  elementtype = "string",
  allowempty = true
})
