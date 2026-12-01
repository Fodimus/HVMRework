base("timetable_action_def")
field({
  name = "end_at",
  type = "number",
  meta = "timeinterval"
})
field({name = "reskin", type = "string"})
field({name = "season_id", type = "number"})
field({
  name = "road_config",
  type = "key",
  link = "road",
  table = "festive_event_roads",
  key = "name"
})
field({
  name = "top_config",
  type = "key",
  link = "top_rewards",
  table = "festive_top_rewards",
  key = "name"
})
field({
  name = "max_anim_state",
  type = "number",
  default = 5
})
field({
  name = "presale_timer",
  type = "number",
  meta = "time.interval",
  default = 86401
})
