base("timetable_action_def")
field({name = "skin", type = "string"})
field({name = "postfix", type = "string"})
field({
  name = "hot_skin",
  type = "string",
  drop_empty = true
})
field({
  name = "packs_list",
  type = "simplelist",
  elementtype = "number"
})
field({name = "benefit", type = "integer"})
