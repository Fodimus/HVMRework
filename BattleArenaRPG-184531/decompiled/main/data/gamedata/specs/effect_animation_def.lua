field({name = "name", type = "string"})
field({name = "z", type = "number"})
field({name = "slot", type = "string"})
field({name = "scale", type = "number"})
field({
  name = "attachments",
  type = "list",
  fields = {
    {name = "slot", type = "string"},
    {name = "name", type = "string"},
    {name = "scale", type = "number"}
  }
})
