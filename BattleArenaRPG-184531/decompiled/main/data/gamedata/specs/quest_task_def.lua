field({
  name = "id",
  type = "integer",
  iskey = true
})
field({
  name = "icon",
  type = "string",
  meta = "image",
  default = "empty"
})
field({
  name = "unlock",
  type = "string",
  default = ""
})
field({
  name = "progress_type",
  type = "string"
})
field({
  name = "progress_target",
  type = "number",
  default = 1
})
field({
  name = "progress_data",
  type = "simplelist",
  elementtype = "number"
})
field({
  name = "triggers",
  type = "list",
  spec = "quest_trigger_def"
})
field({
  name = "rewards",
  type = "list",
  spec = "level_reward_def"
})
field({name = "group", type = "number"})
