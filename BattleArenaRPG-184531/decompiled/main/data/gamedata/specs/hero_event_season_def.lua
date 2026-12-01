field({
  name = "id",
  type = "integer",
  iskey = true
})
field({name = "from", type = "number"})
field({name = "to", type = "number"})
field({
  name = "hero_id",
  type = "key",
  link = "hero_def",
  table = "units",
  key = "id"
})
field({
  name = "top_rewards_name",
  type = "key",
  link = "top_rewards",
  table = "hero_event_top_rewards",
  key = "name"
})
field({
  name = "road_config",
  type = "key",
  link = "road",
  table = "hero_event_roads",
  key = "name"
})
field({name = "reskin", type = "string"})
field({
  name = "presale_timer",
  type = "number",
  meta = "time.interval",
  default = 86401
})
field({
  name = "global_season_id",
  type = "number",
  default = 8
})
field({
  name = "presale_reskin",
  type = "string"
})
