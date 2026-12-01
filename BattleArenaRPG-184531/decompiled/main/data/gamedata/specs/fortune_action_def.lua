field({
  name = "id",
  type = "integer",
  iskey = true
})
field({
  name = "name",
  type = "string",
  default = "fortune"
})
field({name = "level", type = "number"})
field({
  name = "icon",
  type = "string",
  meta = "image"
})
field({
  name = "season_id",
  type = "key",
  link = "season_def",
  table = "fortune",
  key = "id"
})
field({name = "bg", type = "string"})
field({
  name = "start_at",
  type = "number",
  meta = "datetime"
})
field({
  name = "length",
  type = "number",
  meta = "timeinterval"
})
field({
  name = "announcement",
  type = "number",
  meta = "timeinterval"
})
field({
  name = "window",
  type = "string",
  default = "actions"
})
field({
  name = "special_text",
  type = "string"
})
field({
  name = "top_rewards_config",
  type = "key",
  link = "top_rewards",
  table = "fortune_top_rewards",
  key = "name"
})
field({
  name = "relic_skill",
  type = "number"
})
field({
  name = "top_relic_config",
  type = "key",
  link = "top_relic",
  table = "fortune_top_relic",
  key = "name"
})
