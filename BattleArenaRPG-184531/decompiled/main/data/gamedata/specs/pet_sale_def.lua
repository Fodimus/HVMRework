base("timetable_action_def")
field({
  name = "donate_id",
  type = "key",
  link = "donate",
  table = "donate",
  key = "id"
})
field({name = "pet_offset", type = "number"})
field({
  name = "pack",
  type = "list",
  spec = "reward_list_item_def"
})
field({
  name = "extra_data",
  type = "string",
  meta = "json"
})
