field({
  name = "id",
  type = "integer",
  iskey = true
})
field({
  name = "name",
  type = "string",
  default = "artifact"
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
  name = "heroes",
  type = "list",
  spec = "artifact_heroes_def"
})
field({
  name = "icon",
  type = "string",
  meta = "image"
})
field({name = "sale_id", type = "number"})
field({
  name = "hight_sale_id",
  type = "number",
  default = 4
})
field({
  name = "window",
  type = "string",
  default = "actions"
})
field({
  name = "extra_data",
  type = "string",
  meta = "json"
})
