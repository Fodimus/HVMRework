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
  name = "icon",
  type = "string",
  meta = "image"
})
field({name = "level", type = "number"})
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
  name = "window",
  type = "string",
  default = "actions"
})
field({name = "is_new", type = "boolean"})
field({
  name = "pack",
  type = "list",
  spec = "legend_pack_def"
})
field({
  name = "extra_data",
  type = "string",
  meta = "json"
})
