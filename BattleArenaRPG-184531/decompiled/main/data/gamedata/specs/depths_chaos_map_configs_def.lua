field({
  name = "id",
  type = "integer",
  iskey = true
})
field({
  name = "type",
  type = "string",
  ismultikey = true
})
field({
  name = "start_position",
  type = "simplelist",
  elementtype = "number"
})
field({
  name = "bridge_position",
  type = "simplelist",
  elementtype = "number"
})
field({
  name = "map_elements",
  type = "list",
  spec = "map_configs_map_elements_def"
})
field({
  name = "packs",
  type = "list",
  spec = "map_configs_pack_def"
})
field({
  name = "decor",
  type = "list",
  spec = "map_configs_decor_def"
})
field({
  name = "crystal",
  type = "list",
  spec = "map_configs_pack_def"
})
field({
  name = "chest",
  type = "list",
  spec = "map_configs_pack_def"
})
