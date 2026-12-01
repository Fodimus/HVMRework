field({
  name = "id",
  type = "integer",
  iskey = true
})
field({name = "map_size", type = "number"})
field({name = "start_cost", type = "number"})
field({
  name = "bonus_chest_id",
  type = "key",
  link = "bonus_chest",
  table = "pair_chests",
  key = "id"
})
field({
  name = "market_slots",
  type = "simplelist",
  elementtype = "number",
  check_size = "#(markets.by_name.expedition.slots)"
})
field({
  name = "opponents",
  type = "list",
  spec = "expedition_opponent_def"
})
