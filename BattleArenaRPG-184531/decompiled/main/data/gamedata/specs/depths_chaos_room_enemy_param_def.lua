field({
  name = "num",
  type = "integer",
  iskey = true
})
field({name = "level_from", type = "number"})
field({name = "level_to", type = "number"})
field({
  name = "hp_mod",
  type = "number",
  default = 100
})
field({
  name = "dmg_mod",
  type = "number",
  default = 100
})
field({
  name = "enemies_variants",
  type = "simplelist",
  elementtype = "number"
})
field({
  name = "boss_hp_mod",
  type = "number"
})
field({
  name = "boss_dmg_mod",
  type = "number"
})
