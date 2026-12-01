base("base_action_def")
field({
  name = "name",
  type = "string",
  iskey = true
})
field({name = "mul", type = "number"})
field({
  name = "repeat",
  type = "number",
  meta = "timeinterval"
})
field({
  name = "extra_data",
  type = "string",
  meta = "json"
})
field({name = "global", type = "boolean"})
field({
  name = "days",
  type = "simplelist",
  elementtype = "boolean"
})
field({
  name = "day_reset_time",
  type = "number"
})
field({
  name = "sale_id",
  type = "key",
  link = "sale",
  table = "sales",
  key = "id",
  optional = true
})
field({
  name = "building",
  type = "simplelist",
  elementtype = "number"
})
field({
  name = "notification_text",
  type = "string"
})
field({
  name = "show_after_complete",
  type = "boolean"
})
