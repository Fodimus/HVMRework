base("timetable_action_def")
field({
  name = "skin",
  type = "string",
  default = "common"
})
field({
  name = "points_by_quest",
  type = "number",
  default = 5
})
field({
  name = "points_pass_coefficient",
  type = "number",
  default = 2
})
field({
  name = "pass_config",
  type = "key",
  link = "pass",
  table = "vip_tree_pass",
  key = "name",
  ismultikey = true
})
field({
  name = "rewards_config",
  type = "key",
  link = "rewards",
  table = "vip_tree_rewards",
  key = "name",
  ismultikey = true
})
