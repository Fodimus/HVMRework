field({
  name = "id",
  type = "integer",
  iskey = true
})
field({name = "soul_stone", type = "number"})
field({
  name = "packs",
  type = "list",
  spec = "repeat_legend_pack_def"
})
