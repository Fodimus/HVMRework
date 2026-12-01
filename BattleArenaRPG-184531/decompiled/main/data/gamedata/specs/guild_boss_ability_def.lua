field({
  name = "id",
  type = "integer",
  iskey = true
})
field({
  name = "name",
  type = "string",
  default = nil
})
field({
  name = "skill_id",
  type = "key",
  link = "skill_def",
  table = "skills",
  key = "id"
})
field({
  name = "hero_id",
  type = "key",
  link = "unit_def",
  table = "units",
  key = "id"
})
field({name = "level", type = "integer"})
