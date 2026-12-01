field({
  name = "id",
  type = "integer",
  iskey = true
})
field({
  name = "name",
  type = "string",
  default = "hero_packs"
})
field({
  name = "start_at",
  type = "number",
  meta = "datetime"
})
field({
  name = "length",
  type = "number",
  meta = "timeinterval"
})
field({
  name = "announcement",
  type = "number",
  meta = "timeinterval"
})
field({
  name = "icon",
  type = "string",
  meta = "image"
})
field({name = "sale_id", type = "number"})
field({name = "item_id", type = "number"})
field({
  name = "show_after_complete",
  type = "boolean"
})
field({
  name = "relics",
  type = "list",
  spec = "hero_pack_relics_def"
})
field({
  name = "window",
  type = "string",
  default = "actions"
})
