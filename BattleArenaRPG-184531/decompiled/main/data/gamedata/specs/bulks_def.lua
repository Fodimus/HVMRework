field({
  name = "id",
  type = "integer",
  iskey = true
})
field({name = "rank_from", type = "number"})
field({name = "rank_to", type = "number"})
field({
  name = "type",
  type = "enum",
  enum = "reward_type",
  default = 1
})
field({
  name = "pack",
  type = "list",
  spec = "bulks_pack_def"
})
field({name = "is_quant", type = "boolean"})
