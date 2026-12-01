field({
  name = "id",
  type = "integer",
  iskey = true
})
field({name = "from", type = "number"})
field({
  name = "donate_variant",
  type = "number",
  default = 1
})
field({
  name = "rewards_name",
  type = "key",
  link = "rewards",
  table = "guild_bp_rewards",
  key = "name",
  ismultikey = true
})
field({
  name = "seasonal",
  type = "list",
  spec = "guild_bp_season_path_def"
})
field({
  name = "to",
  type = "generated",
  generated = {type = "number"}
})
field({
  name = "season_levels",
  type = "generated",
  generated = {
    type = "list",
    spec = "season_battle_level_variant_def"
  }
})
