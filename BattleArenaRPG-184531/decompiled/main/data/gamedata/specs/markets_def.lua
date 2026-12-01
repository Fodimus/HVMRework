field({
  name = "name",
  type = "string",
  iskey = true
})
field({
  name = "reset_time",
  type = "simplelist",
  elementtype = "number"
})
field({
  name = "refresh_coins",
  type = "enum",
  enum = "currency"
})
field({
  name = "refreshes",
  type = "list",
  spec = "refresh_price_def"
})
field({
  name = "visible_currency",
  type = "enum",
  enum = "currency"
})
field({name = "mix_slots", type = "boolean"})
field({name = "unlock", type = "string"})
field({
  name = "slots",
  type = "list",
  spec = "market_slot_def"
})
field({name = "open_time", type = "number"})
field({
  name = "max_appear_count",
  type = "number"
})
field({
  name = "summon_price",
  type = "number"
})
field({
  name = "summon_currency",
  type = "enum",
  enum = "currency"
})
field({name = "probe", type = "number"})
field({
  name = "drop_list",
  type = "generated",
  generated = {
    type = "drop_list",
    fields = {
      {name = "probe", type = "number"},
      {name = "value", type = "boolean"}
    }
  }
})
