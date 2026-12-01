field({
  name = "id",
  type = "integer",
  iskey = true
})
field({name = "name", type = "string"})
field({
  name = "start",
  type = "struct",
  fields = {
    {name = "m", type = "number"},
    {name = "d", type = "number"},
    {name = "h", type = "number"}
  }
})
