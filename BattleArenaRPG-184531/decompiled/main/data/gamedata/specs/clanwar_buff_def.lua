field({
  name = "id",
  type = "integer",
  iskey = true
})
field({name = "skill", type = "string"})
field({
  name = "affected_camp",
  type = "enum",
  enum = "camp_mod"
})
field({
  name = "buff_id",
  type = "key",
  link = "buff_def",
  table = "buffs",
  key = "id",
  optional = true
})
field({name = "arg", type = "integer"})
field({
  name = "script_args",
  type = "simplelist",
  elementtype = "number"
})
