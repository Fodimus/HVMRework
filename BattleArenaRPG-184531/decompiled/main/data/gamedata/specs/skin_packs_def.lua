base("base_action_def")
field({
  name = "id",
  type = "integer",
  iskey = true
})
field({
  name = "name",
  type = "string",
  default = "skin"
})
field({name = "benefit", type = "integer"})
field({
  name = "skins",
  type = "list",
  spec = "skin_pack_heroes_def"
})
