field({
  name = "category",
  type = "enum",
  enum = "item_category_types",
  iskey = true
})
field({
  name = "qualities",
  type = "list",
  spec = "item_request_quality_def"
})
