field({
  name = "id",
  type = "integer",
  iskey = true
})
field({
  name = "safe_progress_target",
  type = "number",
  default = 1700
})
field({
  name = "safe_can_buy_progress",
  type = "boolean",
  default = false
})
field({
  name = "donate_variant",
  type = "integer",
  default = 1
})
field({
  name = "rewards",
  type = "list",
  spec = "season_reward_def"
})
field({
  name = "first_week",
  type = "generated",
  generated = {
    type = "struct",
    spec = "season_battle_week_def"
  }
})
field({
  name = "rewards_by_progress",
  type = "generated",
  generated = {
    type = "list",
    spec = "season_reward_def"
  }
})
field({
  name = "season_levels",
  type = "generated",
  generated = {
    type = "list",
    spec = "season_battle_level_variant_def"
  }
})
