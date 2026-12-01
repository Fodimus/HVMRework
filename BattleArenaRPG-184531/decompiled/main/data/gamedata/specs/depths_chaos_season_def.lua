field({
  name = "id",
  type = "integer",
  iskey = true
})
field({name = "from", type = "number"})
field({name = "to", type = "number"})
field({
  name = "road_config",
  type = "key",
  link = "road",
  table = "depths_chaos_roads",
  key = "name"
})
field({
  name = "quest_road_config",
  type = "key",
  link = "quest_road",
  table = "depths_chaos_quest_roads",
  key = "name"
})
field({name = "reskin", type = "string"})
field({name = "event_type", type = "string"})
field({name = "event_cup", type = "string"})
field({
  name = "top_rewards_name",
  type = "key",
  link = "top_rewards",
  table = "depths_chaos_top_rewards",
  key = "name"
})
field({
  name = "global_season_id",
  type = "number"
})
field({
  name = "units",
  type = "simplelist",
  elementtype = "number"
})
field({
  name = "souls_shop_avatars",
  type = "key",
  link = "souls_avatars_sale",
  table = "depths_chaos_souls_shop_avatars",
  key = "name"
})
field({
  name = "shop_avatars",
  type = "key",
  link = "avatars_sale",
  table = "depths_chaos_shop_avatars",
  key = "name"
})
