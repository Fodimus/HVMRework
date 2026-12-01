base("quest_task_def")
field({
  name = "chest_point",
  type = "boolean"
})
field({
  name = "show_locked",
  type = "boolean"
})
field({
  name = "show_time",
  type = "struct",
  spec = "time_interval_def"
})
field({
  name = "window",
  type = "string",
  default = nil,
  drop_empty = true
})
field({
  name = "modificator",
  type = "simplelist",
  elementtype = "string",
  default = nil,
  drop_empty = true
})
