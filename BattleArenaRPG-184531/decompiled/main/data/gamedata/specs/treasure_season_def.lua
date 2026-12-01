field({
  name = "id",
  type = "integer",
  iskey = true
})
field({name = "from", type = "number"})
field({name = "to", type = "number"})
field({
  name = "top_rewards_name",
  type = "key",
  link = "top_rewards",
  table = "treasure_top_rewards",
  key = "name",
  ismultikey = true
})
field({
  name = "road_config",
  type = "key",
  link = "road",
  table = "treasure_roads",
  key = "name",
  ismultikey = true
})
field({name = "reskin", type = "string"})
field({
  name = "reskin_icon",
  type = "string"
})
field({
  name = "reskin_text",
  type = "string"
})
field({
  name = "unit_skelet",
  type = "string",
  drop_empty = true
})
field({
  name = "black_spot_skelet",
  type = "string",
  drop_empty = true
})
field({
  name = "final_reward_type",
  type = "enum",
  enum = "extra_reward_type",
  default = 1
})
field({
  name = "final_reward_id",
  type = "number"
})
field({
  name = "final_reward_amount",
  type = "number"
})
