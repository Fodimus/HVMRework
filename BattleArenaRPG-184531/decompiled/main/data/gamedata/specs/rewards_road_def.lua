base("base_action_def")
field({
  name = "id",
  type = "integer",
  iskey = true
})
field({name = "name", type = "string"})
field({
  name = "roads_tier1_config",
  type = "key",
  link = "roads_tier1",
  table = "rewards_road_complete_rewards",
  key = "name",
  ismultikey = true
})
field({
  name = "roads_tier2_config",
  type = "key",
  link = "roads_tier2",
  table = "rewards_road_complete_rewards",
  key = "name",
  ismultikey = true
})
field({
  name = "roads_tier3_config",
  type = "key",
  link = "roads_tier3",
  table = "rewards_road_complete_rewards",
  key = "name",
  ismultikey = true
})
field({
  name = "roads_tier4_config",
  type = "key",
  link = "roads_tier4",
  table = "rewards_road_complete_rewards",
  key = "name",
  ismultikey = true
})
