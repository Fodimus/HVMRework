field({
  name = "action_artifact_bulk_buy_bonus",
  type = "simplelist",
  elementtype = "number"
})
field({
  name = "action_artifact_items_in_pack",
  type = "number"
})
field({
  name = "action_artifact_item_count",
  type = "number"
})
field({
  name = "action_artifact_item_quality",
  type = "simplelist",
  elementtype = "number"
})
field({
  name = "action_artifact_x_value",
  type = "number",
  default = 2
})
field({
  name = "weekly_hero_reset_shift",
  type = "number",
  default = 0
})
field({
  name = "action_hero_pack_x_value",
  type = "number",
  default = 3
})
field({
  name = "action_high_hero_pack_x_value",
  type = "number",
  default = 3
})
field({
  name = "action_high_hero_pack_level",
  type = "number",
  default = 100
})
field({
  name = "monthly_offer_chests_default",
  type = "string",
  default = "1;2;3;4"
})
field({
  name = "monthly_offer_chests",
  type = "string",
  default = "6;7;8;9"
})
field({
  name = "weekly_hero_low_level_units_list",
  type = "simplelist",
  elementtype = "number",
  default = {
    54,
    68,
    42,
    100005,
    47,
    100001,
    61,
    48,
    58
  }
})
field({
  name = "weekly_hero_min_power_prc",
  type = "number",
  default = 60
})
field({
  name = "weekly_titan_min_power_prc",
  type = "number",
  default = 60
})
field({
  name = "generated_hero_max_stars",
  type = "number",
  default = 4
})
field({
  name = "generated_titan_max_stars",
  type = "number"
})
field({
  name = "weekly_hero_groups_by_level",
  type = "simplelist",
  elementtype = "number",
  default = {
    1,
    51,
    86
  }
})
field({
  name = "weekly_hero_sale_groups",
  type = "simplelist",
  elementtype = "number",
  default = {
    5,
    5,
    6
  }
})
field({
  name = "weekly_hero_give_preset_hero_groups",
  type = "simplelist",
  elementtype = "number",
  default = {
    1,
    0,
    0
  }
})
field({
  name = "hero_packs_level_start",
  type = "number",
  default = 3
})
field({
  name = "artifact_level_start",
  type = "number",
  default = 22
})
field({
  name = "return_reward_units",
  type = "simplelist",
  elementtype = "number",
  check = {table = "units", key = "id"}
})
field({
  name = "return_reward_exp_item",
  type = "number",
  default = 0
})
field({
  name = "return_reward_level",
  type = "number",
  default = 61
})
field({
  name = "return_reward_exp_amount_lo",
  type = "number",
  default = 25
})
field({
  name = "return_reward_exp_amount_hi",
  type = "number",
  default = 200
})
field({
  name = "return_reward_accept_time",
  type = "number",
  default = 86400,
  meta = "time.interval"
})
field({
  name = "return_reward_relics",
  type = "simplelist",
  elementtype = "number",
  check = {table = "relics", key = "id"}
})
field({
  name = "action_return_reward_x_value",
  type = "number",
  default = 10
})
field({
  name = "return_reward_offline_time",
  type = "number",
  default = 1728000,
  meta = "time.interval"
})
field({
  name = "hero_packs_is_global_time",
  type = "boolean",
  default = true
})
field({
  name = "legend_packs_is_global_time",
  type = "boolean",
  default = true
})
field({
  name = "quantum_converter_stone_count",
  type = "number",
  default = 25
})
field({
  name = "quantum_converter_stone_out",
  type = "number",
  default = 25
})
field({
  name = "quantum_converter_stone_price",
  type = "number",
  default = 1
})
field({
  name = "quantum_converter_stone_count_max",
  type = "number",
  default = 1000
})
field({
  name = "quantum_converter_stone_gift",
  type = "number",
  default = 1
})
field({
  name = "action_upgrade_new_hero_x_value",
  type = "number",
  default = 3
})
field({
  name = "upgrade_new_hero_start_level",
  type = "number",
  default = 10
})
field({
  name = "upgrade_new_hero_day_limit",
  type = "number",
  default = 10
})
field({
  name = "upgrade_new_hero_session_limit",
  type = "number",
  default = 1
})
field({
  name = "vk_tickets_mail_time",
  type = "number",
  default = 259200,
  meta = "time.interval"
})
field({
  name = "platform_gift_mail_time",
  type = "number",
  default = 86400,
  meta = "time.interval"
})
field({
  name = "first_donate_bonus_max_level",
  type = "number",
  default = 30
})
field({
  name = "first_donate_bonus_mail_time",
  type = "number",
  default = 604800,
  meta = "time.interval"
})
field({
  name = "skin_artifact_level_start",
  type = "number",
  default = 16
})
field({
  name = "skin_artifact_recently_count",
  type = "number",
  default = 6
})
field({
  name = "skin_artifact_max_chest_num",
  type = "number",
  default = 1
})
field({
  name = "cinema_rewards_letter_time",
  type = "number",
  default = 604800
})
field({
  name = "cinema_is_global_time",
  type = "boolean",
  default = true
})
field({
  name = "cinema_platforms",
  type = "simplelist",
  elementtype = "string"
})
field({
  name = "repeat_legend_pack_letter_time",
  type = "number",
  default = 259200
})
field({
  name = "repeat_legend_pack_donate_period",
  type = "number",
  meta = "timeinterval",
  default = 604800
})
field({
  name = "beginner_booster_available",
  type = "boolean"
})
field({
  name = "beginner_booster_letter_time",
  type = "number",
  meta = "timeinterval",
  default = 86400
})
field({
  name = "newbie_offer_alternate_available",
  type = "boolean"
})
field({
  name = "newbie_packs_available",
  type = "boolean"
})
field({
  name = "newbie_packs_version",
  type = "number",
  default = 1
})
field({
  name = "daily_inbox_rewards_order",
  type = "number",
  default = 0
})
field({
  name = "money_box_is_global_time",
  type = "boolean",
  default = true
})
field({
  name = "choice_legend_hero_global_time",
  type = "boolean",
  default = true
})
field({
  name = "rune_pack_global_time",
  type = "boolean",
  default = true
})
field({
  name = "choice_pet_global_time",
  type = "boolean",
  default = true
})
field({
  name = "sale_pet_global_time",
  type = "boolean",
  default = true
})
field({
  name = "vip_cache_time",
  type = "number",
  meta = "timeinterval",
  default = 86400
})
field({
  name = "vip_cache_variant",
  type = "simplelist",
  elementtype = "number"
})
field({
  name = "vip_cache_donater_variant",
  type = "number",
  default = 1
})
field({
  name = "reward_road_ios_skip",
  type = "number",
  default = 1
})
field({
  name = "event_sale_reload_price",
  type = "number"
})
field({
  name = "event_sale_hero_arena",
  type = "number",
  default = 11
})
field({
  name = "event_cache_global_time",
  type = "boolean",
  default = true
})
field({
  name = "global_sale_global_time",
  type = "boolean",
  default = true
})
field({
  name = "hero_deal_global_time",
  type = "boolean",
  default = true
})
field({
  name = "relic_sale_global_time",
  type = "boolean",
  default = true
})
field({
  name = "team_offer_global_time",
  type = "boolean",
  default = true
})
field({
  name = "start_offer_max_level",
  type = "number",
  default = 40
})
field({
  name = "money_box_variants",
  type = "simplelist",
  elementtype = "number"
})
field({
  name = "money_box_newbie_start_variant",
  type = "number",
  default = 1
})
field({
  name = "return_bonus_offline",
  type = "simplelist",
  elementtype = "number"
})
field({
  name = "return_offer_offline_days",
  type = "number",
  default = 14
})
field({
  name = "return_reward_available",
  type = "boolean",
  default = false
})
field({
  name = "guild_boss_min_level",
  type = "number",
  default = 10
})
field({
  name = "legend_hero_start_offer_donate_id",
  type = "number",
  default = 54707
})
field({
  name = "legend_hero_offer_show_timer",
  type = "number",
  meta = "timeinterval",
  default = 28800
})
field({
  name = "legend_hero_offer_stages",
  type = "simplelist",
  elementtype = "number",
  default = {
    12,
    25,
    39
  }
})
field({
  name = "tree_days_global_time",
  type = "boolean"
})
field({
  name = "twiste_choose_global_time",
  type = "boolean",
  default = true
})
field({
  name = "twiste_fortune_count",
  type = "number",
  default = 14
})
field({
  name = "twiste_fortune_count_common",
  type = "number",
  default = 13
})
field({
  name = "twiste_fortune_unic",
  type = "number",
  default = 45
})
field({
  name = "twiste_fortune_best_place",
  type = "number",
  meta = "timeinterval",
  default = 5
})
field({
  name = "twiste_fortune_video_ad_count",
  type = "number",
  default = 3
})
field({
  name = "twiste_max_free_tickets",
  type = "number",
  default = 2
})
field({
  name = "titans_rune_pack_global_time",
  type = "boolean",
  default = true
})
field({
  name = "titans_spark_pack_global_time",
  type = "boolean",
  default = true
})
field({
  name = "rewards_path_max_level",
  type = "number",
  default = 15
})
field({
  name = "login_quest_max_level",
  type = "number",
  default = 25
})
