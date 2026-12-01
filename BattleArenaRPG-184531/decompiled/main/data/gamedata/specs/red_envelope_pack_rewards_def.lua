field({
  name = "product_id",
  type = "integer",
  iskey = true
})
field({
  name = "chest_id",
  type = "number",
  link = "chest",
  table = "pair_chests",
  key = "id"
})
field({
  name = "chest_amount",
  type = "number"
})
field({
  name = "envelope_id",
  type = "number",
  link = "red_envelope",
  table = "red_envelope",
  key = "id"
})
