field({
  name = "name",
  type = "string",
  iskey = true
})
field({name = "reskin", type = "string"})
field({
  name = "announcement",
  type = "number",
  meta = "timeinterval"
})
field({
  name = "demons",
  type = "simplelist",
  elementtype = "number"
})
field({
  name = "names",
  type = "simplelist",
  elementtype = "number"
})
field({
  name = "top_rewards_name",
  type = "key",
  link = "top_rewards",
  table = "depths_chaos_event_top_rewards",
  key = "name"
})
field({
  name = "road_config",
  type = "key",
  link = "road",
  table = "depths_chaos_event_roads",
  key = "name"
})
