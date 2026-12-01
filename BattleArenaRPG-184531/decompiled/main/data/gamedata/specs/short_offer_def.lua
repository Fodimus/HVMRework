field({
  name = "id",
  type = "integer",
  iskey = true
})
field({
  name = "offer_name",
  type = "string",
  iskey = true
})
field({name = "level", type = "number"})
field({
  name = "length",
  type = "number",
  meta = "timeinterval"
})
field({
  name = "need_parameter",
  type = "boolean"
})
field({
  name = "related_action",
  type = "string"
})
field({
  name = "related_action_time",
  type = "number",
  meta = "timeinterval"
})
field({
  name = "action_config",
  type = "string"
})
field({
  name = "config",
  type = "list",
  spec = "short_offer_config_def"
})
