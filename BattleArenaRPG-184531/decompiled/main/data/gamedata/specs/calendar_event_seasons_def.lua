base("timetable_action_def")
field({name = "reskin", type = "string"})
field({
  name = "road_config",
  type = "key",
  link = "road",
  table = "calendar_event_rewards",
  key = "name"
})
