field({
  name = "id",
  type = "integer",
  iskey = true
})
field({
  name = "type",
  type = "string",
  iskey = true
})
field({name = "drop_line", type = "string"})
field({
  name = "levels",
  type = "list",
  spec = "chest_levels_def"
})
field({
  name = "rewards",
  type = "list",
  spec = "level_reward_def"
})
field({name = "view_coin", type = "string"})
field({
  name = "quest_events",
  type = "simplelist",
  elementtype = "string"
})
