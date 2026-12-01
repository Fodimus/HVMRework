field({
  name = "basic_growth",
  type = "number"
})
field({
  name = "growths",
  type = "list",
  spec = "skill_growth_def",
  max_count = 4
})
field({
  name = "skill_id",
  type = "key",
  iskey = true,
  link = "skill",
  table = "skills",
  key = "id"
})
field({name = "priority", type = "number"})
field({name = "unlock", type = "number"})
field({
  name = "unlock_monster",
  type = "number"
})
field({name = "init_level", type = "number"})
field({name = "icon", type = "string"})
field({
  name = "subordinate_to",
  type = "number"
})
