field({
  name = "level",
  type = "integer",
  iskey = true
})
field({
  name = "donates",
  type = "simplelist",
  elementtype = "number",
  elementlink = {
    table = "waterfall_offer_level_rewards",
    key = "id"
  }
})
field({name = "legend_set", type = "boolean"})
field({
  name = "heroes",
  type = "simplelist",
  elementtype = "number"
})
