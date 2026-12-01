base("base_action_def")
field({
  name = "id",
  type = "integer",
  iskey = true
})
field({name = "name", type = "string"})
field({
  name = "type",
  type = "enum",
  enum = "red_envelope_type"
})
