base("timetable_action_def")
field({
  name = "rewards_config",
  type = "key",
  link = "rewards",
  table = "legend_hero_offer_rewards",
  key = "id",
  ismultikey = true
})
