field({
  name = "level",
  type = "integer",
  iskey = true
})
field({
  name = "max_skillpoints",
  type = "number"
})
field({
  name = "buy_energy_max",
  type = "number"
})
field({
  name = "buy_relic_coins_max",
  type = "number"
})
field({
  name = "max_mercenary_heroes",
  type = "number"
})
field({
  name = "raid_multiple",
  type = "boolean",
  expand = true
})
field({
  name = "spaceport_money_bonus",
  type = "number"
})
field({
  name = "summon_trade_ship",
  type = "boolean",
  expand = true
})
field({
  name = "summon_pirate_ship",
  type = "boolean",
  expand = true
})
field({
  name = "level_bonus",
  type = "number"
})
field({
  name = "buy_skillpoints_cd_reset",
  type = "number",
  expand = true
})
field({
  name = "crystals_max_enchancement",
  type = "boolean",
  expand = true
})
field({
  name = "required_base_crystal",
  type = "number"
})
field({
  name = "speedup_available",
  type = "boolean",
  expand = true
})
field({
  name = "free_pair_chest",
  type = "boolean",
  expand = true
})
field({name = "chat_limit", type = "number"})
field({
  name = "shop_chest_max_buy",
  type = "list",
  spec = "vip_level_chest_max_buy_def"
})
field({
  name = "buy_exercises_daily_limit",
  type = "number"
})
field({
  name = "max_shop_refreshes",
  type = "number"
})
field({
  name = "max_spaceport_refreshes",
  type = "number"
})
field({
  name = "pvp_arena_chests_automod",
  type = "boolean",
  expand = true
})
field({
  name = "video_offer_double",
  type = "boolean",
  expand = true
})
field({
  name = "spaceport_auto",
  type = "boolean",
  expand = true
})
field({
  name = "attackpoints_resets",
  type = "integer",
  expand = true,
  default = 0
})
field({
  name = "buy_elixir_max",
  type = "number"
})
field({
  name = "buy_tournament_tickets_max",
  type = "number",
  expand = true,
  default = 1
})
field({
  name = "buy_bastion_tickets_max",
  type = "number",
  expand = true,
  default = 1
})
field({
  name = "islands_auto",
  type = "boolean",
  expand = true
})
field({
  name = "guild_expedition_auto",
  type = "boolean",
  expand = true
})
field({
  name = "dungeon_auto",
  type = "boolean",
  expand = true
})
field({
  name = "is_last",
  type = "generated",
  generated = {type = "boolean"}
})
field({
  name = "max_dungeon_restart",
  type = "integer",
  expand = true,
  default = 0
})
field({
  name = "guild_boss_auto",
  type = "boolean",
  expand = true
})
field({
  name = "buy_assignments_keys_max",
  type = "number"
})
field({
  name = "paragon_auto",
  type = "boolean",
  expand = true
})
