field({
  name = "id",
  iskey = true,
  type = "key",
  link = "skin",
  table = "skins",
  key = "id"
})
field({
  name = "donate_id",
  type = "key",
  link = "donate",
  table = "donate",
  key = "id"
})
field({
  name = "currency",
  type = "enum",
  enum = "currency"
})
field({name = "bonus", type = "integer"})
field({
  name = "start_sale_at",
  type = "number",
  meta = "datetime"
})
field({
  name = "end_sale_at",
  type = "number",
  meta = "datetime"
})
field({name = "global", type = "boolean"})
