field({
  name = "item_id",
  type = "integer",
  iskey = true
})
field({name = "price", type = "number"})
field({
  name = "components",
  type = "list",
  spec = "craft_components_def"
})
