field({
  name = "id",
  type = "integer",
  iskey = true
})
field({
  name = "season_id",
  type = "key",
  link = "season",
  table = "challenge_seasons",
  key = "id",
  ismultikey = true
})
field({name = "from", type = "number"})
field({name = "to", type = "number"})
field({name = "task_id", type = "number"})
field({
  name = "type",
  type = "enum",
  enum = "challenge_type"
})
field({
  name = "rewards_name",
  type = "key",
  link = "rewards",
  table = "challenge_rewards",
  key = "name",
  ismultikey = true
})
field({
  name = "relic_skill",
  type = "number"
})
field({
  name = "play_hero_id",
  type = "simplelist",
  elementtype = "number"
})
field({
  name = "is_champion",
  type = "boolean"
})
