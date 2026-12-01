base("timetable_action_def")
field({
  name = "reskin",
  type = "string",
  default = "common"
})
field({
  name = "road_config",
  type = "key",
  link = "road",
  table = "bingo_titans_road",
  key = "name"
})
