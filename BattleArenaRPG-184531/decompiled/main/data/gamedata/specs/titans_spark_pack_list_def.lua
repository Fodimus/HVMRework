field({
  name = "num",
  type = "integer",
  iskey = true,
  validate = "list_index"
})
field({
  name = "donate_id",
  type = "key",
  link = "donate",
  table = "donate",
  key = "id",
  optional = true
})
field({
  name = "sales_id",
  type = "key",
  link = "sale",
  table = "titans_spark_pack_sales",
  key = "id"
})
