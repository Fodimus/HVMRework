field({
  name = "id",
  type = "integer",
  iskey = true
})
field({
  name = "spaceport_complexity",
  type = "integer",
  ismultikey = true
})
field({name = "map_size", type = "number"})
field({
  name = "scan_type",
  type = "enum",
  enum = "spaceport_scan_type",
  default = 1
})
field({
  name = "opponents",
  type = "list",
  spec = "spaceport_opponent_def"
})
field({
  name = "final_chest_type_name",
  type = "string"
})
field({name = "bonus_gold", type = "number"})
