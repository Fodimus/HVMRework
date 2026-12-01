field({
  name = "id",
  type = "integer",
  iskey = true
})
field({name = "from", type = "number"})
field({name = "to", type = "number"})
field({name = "season_id", type = "number"})
field({
  name = "top_rewards_name",
  type = "key",
  link = "top_rewards",
  table = "clanwar_top_rewards",
  key = "name"
})
field({
  name = "road_config",
  type = "key",
  link = "road",
  table = "clanwar_roads",
  key = "name"
})
field({
  name = "reskin",
  type = "string",
  drop_empty = true
})
field({
  name = "join_time_to",
  type = "generated",
  generated = {type = "integer"}
})
