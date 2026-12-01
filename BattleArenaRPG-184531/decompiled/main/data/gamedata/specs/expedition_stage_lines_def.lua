field({
  name = "id",
  type = "integer",
  iskey = true
})
field({
  name = "start_level",
  type = "number"
})
field({name = "end_level", type = "number"})
field({
  name = "guardians_list",
  type = "simplelist",
  elementtype = "number"
})
field({
  name = "bosses_list",
  type = "simplelist",
  elementtype = "number"
})
field({
  name = "items_list",
  type = "simplelist",
  elementtype = "number",
  element_check = "items.by_id[value]",
  element_meta = "link('items','id')"
})
