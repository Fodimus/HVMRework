field({
  name = "id",
  type = "integer",
  iskey = true
})
field({
  name = "drop_line",
  type = "key",
  link = "drop_def",
  table = "assignments_task_drop",
  key = "line_id"
})
