field({
  name = "id",
  type = "integer",
  iskey = true
})
field({name = "type", type = "string"})
field({name = "count", type = "number"})
field({name = "probe", type = "number"})
field({
  name = "buff",
  type = "list",
  spec = "hero_event_recover_buff_def"
})
