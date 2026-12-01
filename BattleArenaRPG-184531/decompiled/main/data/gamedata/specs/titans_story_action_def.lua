base("timetable_action_def")
field({
  name = "rewards_config",
  type = "key",
  link = "rewards",
  table = "titans_story_rewards",
  key = "name",
  ismultikey = true
})
