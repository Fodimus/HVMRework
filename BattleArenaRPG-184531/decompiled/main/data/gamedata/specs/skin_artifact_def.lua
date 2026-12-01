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
  name = "active_length",
  type = "number",
  meta = "timeinterval",
  default = 86400
})
field({
  name = "icon",
  type = "string",
  meta = "image"
})
field({
  name = "window",
  type = "string",
  default = "actions"
})
field({name = "benefit", type = "number"})
field({
  name = "skins",
  type = "list",
  spec = "artifact_skins_def"
})
