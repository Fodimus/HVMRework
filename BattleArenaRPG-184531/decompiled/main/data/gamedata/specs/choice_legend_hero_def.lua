base("timetable_action_def")
field({
  name = "extra_data",
  type = "string",
  meta = "json"
})
field({
  name = "sale_id",
  type = "key",
  link = "sale",
  table = "sales",
  key = "id",
  optional = true
})
