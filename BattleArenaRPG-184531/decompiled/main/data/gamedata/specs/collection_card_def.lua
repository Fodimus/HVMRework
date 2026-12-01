field({
  name = "id",
  type = "integer",
  iskey = true
})
field({
  name = "collection_id",
  type = "key",
  link = "collection",
  table = "collections",
  key = "id",
  ismultikey = true
})
