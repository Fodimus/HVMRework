field({
  name = "num",
  type = "integer",
  iskey = true
})
field({
  name = "quality",
  type = "integer",
  meta = "item.quality"
})
field({
  name = "filters",
  type = "simplelist",
  elementtype = "string",
  meta = "drop.filter"
})
field({
  name = "probe",
  type = "number",
  meta = "list.probe"
})
