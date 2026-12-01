field({
  name = "id",
  type = "integer",
  iskey = true
})
field({name = "start_at", type = "number"})
field({
  name = "season_id",
  ismultikey = true,
  type = "key",
  link = "season",
  table = "season_battle_seasons",
  key = "id"
})
field({
  name = "quests",
  type = "list",
  spec = "season_battle_week_quest_def"
})
field({
  name = "reskin",
  type = "string",
  default = ""
})
field({
  name = "next",
  type = "generated",
  generated = {
    type = "struct",
    spec = "season_battle_week_def"
  }
})
