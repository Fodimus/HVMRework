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
field({name = "max_hp", type = "number"})
field({name = "probe", type = "number"})
field({name = "max_amount", type = "number"})
field({
  name = "on_stage_min_amount",
  type = "simplelist",
  elementtype = "number"
})
field({
  name = "on_stage_max_amount",
  type = "simplelist",
  elementtype = "number"
})
