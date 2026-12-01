field({
  name = "id",
  type = "integer",
  iskey = true
})
field({name = "icon", type = "string"})
field({
  name = "progress_type",
  type = "string"
})
field({
  name = "quest_config",
  type = "list",
  spec = "guild_bp_quest_variant_def"
})
field({
  name = "extra_data",
  type = "string",
  meta = "json"
})
field({name = "disabled", type = "boolean"})
