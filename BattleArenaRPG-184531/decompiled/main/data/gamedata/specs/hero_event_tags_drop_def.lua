field({
  name = "id",
  type = "integer",
  iskey = true
})
field({
  name = "drop",
  type = "list",
  spec = "hero_event_buff_drop_def"
})
field({
  name = "drop_list",
  type = "generated",
  generated = {
    type = "drop_list",
    fields = {
      {name = "probe", type = "number"},
      {name = "value", type = "number"}
    }
  }
})
