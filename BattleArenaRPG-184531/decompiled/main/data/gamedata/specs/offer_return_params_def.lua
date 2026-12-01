field({
  name = "id",
  type = "integer",
  key = "id",
  iskey = true
})
field({name = "subscribe", type = "number"})
field({
  name = "offers",
  type = "list",
  spec = "offer_return_pack_def"
})
