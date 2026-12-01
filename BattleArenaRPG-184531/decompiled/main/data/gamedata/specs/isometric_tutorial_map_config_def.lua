field({
  name = "id",
  type = "integer",
  iskey = true
})
field({
  name = "bridge_position",
  type = "simplelist",
  elementtype = "number"
})
field({
  name = "bridge_down",
  type = "boolean"
})
field({
  name = "map_elements",
  type = "list",
  spec = "map_configs_map_elements_def"
})
field({
  name = "decor",
  type = "list",
  spec = "map_configs_decor_def"
})
field({
  name = "enemy_units",
  type = "list",
  spec = "isometric_tutorial_enemy_units_def"
})
field({
  name = "points_of_interest",
  type = "list",
  spec = "isometric_tutorial_map_point_of_interests_def"
})
field({
  name = "collectables",
  type = "list",
  spec = "isometric_tutorial_map_collectables_def"
})
field({
  name = "chests",
  type = "list",
  spec = "isometric_tutorial_map_chests_def"
})
