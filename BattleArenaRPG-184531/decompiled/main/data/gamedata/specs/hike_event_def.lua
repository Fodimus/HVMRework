base("timetable_action_def")
field({
  name = "end_at",
  type = "number",
  meta = "timeinterval"
})
field({name = "reskin", type = "string"})
field({
  name = "back_reskin",
  type = "string"
})
field({name = "season_id", type = "number"})
field({
  name = "road_config",
  type = "key",
  link = "road",
  table = "hike_event_road",
  key = "name"
})
