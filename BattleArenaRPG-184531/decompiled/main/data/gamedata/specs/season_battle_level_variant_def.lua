field({
  name = "level",
  type = "string",
  iskey = true
})
field({
  name = "id",
  type = "integer",
  iskey = true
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
  name = "advanced_donate_id",
  type = "key",
  link = "advanced_donate",
  table = "donate",
  key = "id",
  optional = true
})
field({
  name = "show_without_pass",
  type = "boolean",
  default = true
})
field({
  name = "additional_features",
  type = "simplelist",
  elementtype = "string"
})
