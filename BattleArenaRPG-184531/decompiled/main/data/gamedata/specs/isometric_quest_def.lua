field({
  name = "id",
  type = "integer",
  iskey = true
})
field({
  name = "target_island",
  type = "number"
})
field({
  name = "target_position",
  type = "simplelist",
  elementtype = "number"
})
field({
  name = "extra_data",
  type = "string",
  meta = "json"
})
field({
  name = "rewards_id",
  type = "key",
  link = "rewards",
  table = "isometric_quests_rewards",
  key = "id",
  optional = true
})
