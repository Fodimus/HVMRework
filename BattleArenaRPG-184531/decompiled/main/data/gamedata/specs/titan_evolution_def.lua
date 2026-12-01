field({
  name = "id",
  type = "integer",
  iskey = true
})
field({
  name = "equipment_name",
  type = "key",
  link = "equipment_slots",
  table = "titan_equipment_templates",
  key = "name"
})
field({
  name = "rank_name",
  type = "key",
  link = "rank",
  table = "titan_rank_templates",
  key = "name"
})
field({
  name = "levelup_name",
  type = "key",
  link = "levelup",
  table = "titan_levelup_templates",
  key = "name"
})
