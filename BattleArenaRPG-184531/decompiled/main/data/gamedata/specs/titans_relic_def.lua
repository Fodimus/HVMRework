field({
  name = "id",
  type = "integer",
  iskey = true
})
field({
  name = "skill_id",
  type = "key",
  link = "skill",
  table = "titans_unical_skills",
  key = "id"
})
field({
  name = "tag",
  type = "string",
  default = "",
  meta = "unit.tag"
})
field({
  name = "quality",
  type = "integer",
  meta = "item.quality"
})
field({name = "stars", type = "number"})
field({
  name = "sell_price",
  type = "number",
  default = 100
})
field({name = "arg0", type = "number"})
field({
  name = "buy_price",
  type = "number",
  default = 1
})
field({name = "no_drop", type = "boolean"})
