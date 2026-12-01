base("timetable_action_def")
field({
  name = "boss_config_id",
  type = "key",
  link = "boss_config",
  table = "guild_boss_configs",
  key = "id"
})
field({
  name = "rewards_name",
  type = "key",
  link = "rewards",
  table = "guild_boss_rewards",
  key = "name"
})
field({
  name = "end_at",
  type = "number",
  meta = "timeinterval"
})
field({name = "season_id", type = "number"})
