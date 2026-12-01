base("timetable_action_def")
field({
  name = "road_config",
  type = "key",
  link = "road",
  table = "military_roads",
  key = "name"
})
