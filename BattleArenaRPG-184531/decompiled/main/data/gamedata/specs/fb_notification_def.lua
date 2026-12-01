field({
  name = "id",
  type = "integer",
  iskey = true
})
field({
  name = "notification_id",
  type = "string",
  iskey = true
})
field({name = "active", type = "boolean"})
field({
  name = "priority",
  type = "number",
  default = 0
})
field({
  name = "active_events",
  type = "list",
  spec = "fb_active_event_def"
})
