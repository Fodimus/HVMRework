base("base_action_def")
field({
  name = "id",
  type = "integer",
  iskey = true
})
field({name = "name", type = "string"})
field({name = "item_id", type = "number"})
field({
  name = "pack",
  type = "list",
  spec = "high_hero_packs_pack_def"
})
