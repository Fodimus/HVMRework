base("timetable_action_def")
field({name = "reskin", type = "string"})
field({
  name = "main_skin",
  type = "key",
  link = "main_skin_def",
  table = "skins",
  key = "id"
})
