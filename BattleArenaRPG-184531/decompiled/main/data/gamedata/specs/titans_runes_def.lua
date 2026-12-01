field({
  name = "id",
  type = "integer",
  iskey = true
})
field({name = "group_id", type = "integer"})
field({
  name = "quality",
  type = "integer",
  meta = "item.quality"
})
field({name = "icon", type = "string"})
field({
  name = "template",
  type = "key",
  link = "rune_template_def",
  table = "titans_runes_templates",
  key = "name"
})
field({name = "type", type = "string"})
field({name = "no_drop", type = "boolean"})
