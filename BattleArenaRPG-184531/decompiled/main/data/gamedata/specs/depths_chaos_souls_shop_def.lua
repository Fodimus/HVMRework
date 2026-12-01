field({
  name = "slot_id",
  type = "integer",
  iskey = true
})
field({
  name = "slot_type",
  type = "key",
  link = "slot_def",
  table = "depths_chaos_souls_shop_slots",
  key = "type"
})
