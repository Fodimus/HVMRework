field({
  name = "id",
  type = "integer",
  iskey = true
})
field({
  name = "hero_id",
  type = "key",
  link = "hero",
  table = "units",
  key = "id",
  ismultikey = true
})
field({name = "slot_id", type = "integer"})
field({
  name = "type",
  type = "enum",
  enum = "skin_types"
})
field({name = "is_default", type = "boolean"})
field({
  name = "price_template",
  type = "key",
  link = "skin_price_template_def",
  table = "titans_skin_price_template",
  key = "name"
})
field({
  name = "template",
  type = "key",
  link = "skin_template_def",
  table = "titans_skin_template",
  key = "name"
})
field({name = "icon", type = "string"})
field({name = "skelet", type = "string"})
field({
  name = "available_for_sale",
  type = "boolean",
  default = true
})
field({
  name = "bg_name",
  type = "string",
  drop_empty = true
})
