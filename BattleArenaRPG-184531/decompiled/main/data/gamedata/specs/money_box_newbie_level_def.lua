field({
  name = "id",
  type = "integer",
  iskey = true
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
field({
  name = "points",
  type = "list",
  spec = "money_box_newbie_point_def"
})
