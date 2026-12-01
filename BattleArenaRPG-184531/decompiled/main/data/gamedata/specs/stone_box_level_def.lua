field({
  name = "id",
  type = "integer",
  iskey = true
})
field({
  name = "min_vip_level",
  type = "integer"
})
field({
  name = "max_vip_level",
  type = "integer"
})
field({name = "price_from", type = "number"})
field({name = "price_to", type = "number"})
field({
  name = "donate_id",
  type = "key",
  link = "donate",
  table = "donate",
  key = "id"
})
field({name = "coeff", type = "integer"})
field({name = "quantums", type = "integer"})
field({
  name = "points",
  type = "list",
  spec = "stone_box_point_def"
})
