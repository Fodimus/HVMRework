base("base_action_def")
field({
  name = "id",
  type = "integer",
  iskey = true
})
field({name = "name", type = "string"})
field({name = "bg", type = "string"})
field({
  name = "hero",
  type = "string",
  optional = true
})
field({
  name = "bg_anim",
  type = "string",
  optional = true
})
field({name = "bg_in_game", type = "string"})
field({
  name = "bg_rect",
  type = "simplelist",
  elementtype = "number"
})
field({
  name = "bg_h_mirror",
  type = "boolean"
})
field({name = "hero_scale", type = "number"})
field({
  name = "rewards_config",
  type = "key",
  link = "config",
  table = "event_sale_rewards",
  key = "name",
  ismultikey = true
})
field({
  name = "road_config",
  type = "key",
  link = "road",
  table = "event_sale_roads",
  key = "name",
  ismultikey = true
})
field({
  name = "extra_data",
  type = "string",
  meta = "json"
})
