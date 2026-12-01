enum({
  name = "camp",
  values = {
    left = 1,
    both = 0,
    right = -1
  }
})
enum({
  name = "camp_mod",
  values = {
    self = 1,
    both = 0,
    enemy = -1
  }
})
enum({
  name = "unit_type",
  values = {
    "hero",
    "monster",
    "mercenary",
    "pet",
    "titan"
  }
})
enum({
  name = "unit_class_type",
  values = {
    none = 0,
    "common",
    "legend",
    "unic"
  }
})
enum({
  name = "unit_position",
  values = {
    "undefined",
    "back",
    "center",
    "front"
  }
})
enum({
  name = "unit_role",
  values = {
    "undefined",
    "tank",
    "killer",
    "support",
    "doctor"
  }
})
enum({
  name = "resonance_effect_type",
  values = {
    "group_damage",
    "group_poison",
    "group_silence",
    "group_fear",
    "group_heal",
    "group_shield",
    "group_resurrection_block",
    "self_hit_shield",
    "group_invulnerability_block",
    "group_remove_invulnerability",
    "group_execution"
  }
})
enum({
  name = "unit_status",
  values = {
    active = 0,
    "dev",
    "disabled"
  }
})
enum({
  name = "skill_target_type",
  values = {
    unknown = 0,
    "target",
    "random",
    "nearest",
    "farthest",
    "strongest",
    "self",
    "weakest",
    "maxmp",
    "minmp",
    "maxint",
    "maxphysdmg",
    "minmagicresisit",
    "minhp",
    "vMaxad",
    "rkiller",
    "rtank",
    "rsupport",
    "rdoctor",
    "t_unholy",
    "ut_hero",
    "maxmstr"
  }
})
enum({
  name = "skill_target_select_type",
  values = {
    none = 0,
    "unit",
    "area",
    "aoe_area",
    "direction"
  }
})
enum({
  name = "skill_target_select_visual",
  values = {
    default = 0,
    "heal",
    "teleport",
    "exchange"
  }
})
enum({
  name = "skill_active_type",
  values = {
    "active",
    "passive",
    "aura",
    "negative_aura",
    "support",
    "connection"
  }
})
enum({
  name = "skill_track_type",
  values = {
    basic = 0,
    "projectile",
    "chain"
  }
})
enum({
  name = "damage_type",
  values = {
    unknown = 0,
    "phisical",
    "magic",
    "heal",
    "holy"
  }
})
enum({
  name = "shield_type",
  values = {
    unknown = 0,
    "phisical",
    "magic",
    "all"
  }
})
enum({
  name = "unit_state",
  values = {
    "idle",
    "move",
    "attack",
    "hurt",
    "dying",
    "dead",
    "birth",
    "transition",
    "cheer"
  }
})
enum({
  name = "gender",
  values = {
    unknown = 0,
    "male",
    "female"
  }
})
enum({
  name = "battle_state",
  values = {
    "start",
    "play",
    "finish"
  }
})
enum({
  name = "skin_types",
  values = {
    none = 0,
    "common",
    "rare",
    "epic",
    "heroic"
  }
})
enum({
  name = "reward_type",
  values = {
    none = 0,
    "item",
    "hero",
    "money",
    "exp",
    "spaceport_coins",
    "arena_coins",
    "honour_coins",
    "guild_coins",
    "energy",
    "gems",
    "expedition_coins",
    "relic_coins",
    "relic",
    "avatar",
    "elixir",
    "--parts--",
    "attackpoints",
    "tournament_tickets",
    "tournament_coins",
    "converter_stone",
    "dungeon_coins",
    "sign_chaos",
    "sign_order",
    "sign_nature",
    "sign_darkness",
    "sign_soul",
    "skin",
    "skin_coins",
    "skin_coins_rnd3",
    "fortune_coins",
    "collection_item",
    "boss_attackpoints",
    "personal_progress",
    "guild_progress",
    "skin_rnd",
    "excellence_points",
    "mine_coins",
    "relic_rnd",
    "pet",
    "pet_coins",
    "pet_fragments",
    "assignments_keys",
    "rune",
    "paragon_mana",
    "cyber_item",
    "essence",
    "bastion_tickets",
    "bastion_soul",
    "clanwar_perk",
    "rnd_clanwar_perk",
    "start_quest_point",
    "arena_attack",
    "valor_points",
    "paragon_mana2",
    "titan",
    "elemental_stone",
    "elemental_stone_1",
    "elemental_stone_2",
    "elemental_stone_3",
    "elemental_stone_4",
    "elemental_stone_5",
    "elemental_stone_rnd",
    "titan_item",
    "titan_attack",
    "titan_trophy",
    "titans_coins",
    "synergy",
    "festive_item",
    "hike_tickets",
    "hike_points",
    "he_attack",
    "he_coins",
    "titans_arena_attack",
    "twiste_tickets",
    "bingo_skip",
    "titans_rune",
    "depths_chaos_attack",
    "depths_chaos_coins",
    "depths_chaos_coins2",
    "titans_relic",
    "titans_sign_chaos",
    "titans_sign_nature",
    "titans_sign_order",
    "titans_sign_coins_rnd",
    "titans_skin",
    "relic_socket_coins",
    "depths_chaos_souls"
  }
})
enum({
  name = "battle_result_code",
  values = {
    win = 0,
    "lose",
    "timeout",
    "cancel",
    "draw"
  }
})
value({
  name = "use_credits_action",
  value = 5
})
value({
  name = "skill_points_purchase_count",
  value = 10
})
value({
  name = "pet_skill_points_purchase_count",
  value = 5
})
value({
  name = "energy_points_purchase_count",
  value = 120
})
value({
  name = "soul_chest_cd",
  value = 86400
})
value({
  name = "soul_chests_in_row",
  value = 2
})
value({
  name = "soul_count_max",
  value = 10
})
value({
  name = "max_unit_stars",
  value = 15
})
value({
  name = "unit_stars_count",
  value = 5
})
value({
  name = "unit_upgrade_stars_count",
  value = 5
})
enum({
  name = "item_category_types",
  values = {
    "parts",
    "fragment",
    "reel",
    "soul_stone",
    "consumables",
    "synthetics",
    "exp",
    "garbage",
    "enchanting",
    "artifact",
    "common_soul_stone",
    "mine_instrument",
    "hammer_instrument",
    "pet_soul_stone",
    "rune_spark",
    "titan_soul_stone",
    "titan_exp",
    "titan_spark",
    "titan_equip",
    "titan_fragment",
    "titans_rune_spark",
    "relic_core",
    "legend_common_soul_stone"
  }
})
enum({
  name = "currency",
  values = {
    none = 0,
    "gold",
    "gems",
    "spaceport_coins",
    "arena_coins",
    "honour_coins",
    "guild_coins",
    "expedition_coins",
    "relic_coins",
    "elixir",
    "tournament_coins",
    "tournament_tickets",
    "converter_stone",
    "dungeon_coins",
    "sign_chaos",
    "sign_order",
    "sign_nature",
    "sign_darkness",
    "sign_soul",
    "fortune_coins",
    "mine_coins",
    "pet_coins",
    "pet_fragments",
    "bastion_tickets",
    "essence",
    "bastion_soul",
    "titans_coins",
    "hike_tickets",
    "he_coins",
    "twiste_tickets",
    "depths_chaos_coins",
    "depths_chaos_coins2",
    "depths_chaos_souls",
    "titans_sign_chaos",
    "titans_sign_nature",
    "titans_sign_order"
  }
})
enum({
  name = "skin_currency",
  values = {
    "sign_chaos",
    "sign_order",
    "sign_nature",
    "sign_darkness",
    "sign_soul"
  }
})
enum({
  name = "titans_skin_currency",
  values = {
    "titans_sign_chaos",
    "titans_sign_nature",
    "titans_sign_order"
  }
})
enum({
  name = "chapters_settings",
  values = {min = 1, max = 14}
})
value({name = "arena_cd", value = 600})
value({
  name = "arena_cd_reset",
  value = 50
})
value({
  name = "arena_max_chances",
  value = 5
})
value({
  name = "arena_fight",
  value = 90
})
enum({
  name = "exercises_group",
  values = {
    "island_items",
    "island_resources",
    "island_guardian"
  }
})
enum({
  name = "exercises",
  values = {
    temple = 20001,
    arena = 20002,
    hill = 20003,
    city = 20004,
    showdown = 20005
  }
})
value({
  name = "raid_ticket_item_id",
  value = 390
})
value({
  name = "spaceport_max_resets",
  value = 1
})
value({
  name = "spaceport_map_height",
  value = 8
})
value({
  name = "challenge_leagues_amount",
  value = 8
})
enum({
  name = "special_shops",
  values = {
    "trade_ship",
    "pirate_ship"
  }
})
enum({
  name = "quest_trigger_type",
  values = {
    "vip_level",
    "daily_time_after",
    "daily_time_before",
    "team_level",
    "vip_level_eq",
    "vip_level_less",
    "today_not_complete",
    "complete_stage",
    "have_item",
    "payment_active",
    "exercise_is_active",
    "hardness_available",
    "tournament_available",
    "quantum_converter_available",
    "assignments_pass_available",
    "bastion_available",
    "start_quest_stage"
  }
})
enum({
  name = "quest_state",
  values = {
    inactive = 0,
    "active",
    "complete",
    "taken"
  }
})
enum({
  name = "mail",
  values = {"arena_win"}
})
value({
  name = "pvp_arena_chest_souls",
  value = 35
})
value({
  name = "pvp_arena_souls_chest_type",
  value = "arena_souls_chest"
})
value({
  name = "pvp_arena_souls_chest_tokens",
  value = 100
})
enum({
  name = "pvp_arena_chest_state",
  values = {
    empty = 0,
    "closed",
    "opening",
    "opened"
  }
})
value({
  name = "pvp_arena_chest_slots",
  value = 5
})
value({
  name = "pvp_arena_chest_locked_slot",
  value = 5
})
enum({
  name = "building_state",
  values = {
    "constracting",
    "absent",
    "active"
  }
})
value({
  name = "max_guild_members",
  value = 50
})
enum({
  name = "guild_type",
  values = {
    open = 0,
    invite = 1,
    close = 2
  }
})
enum({
  name = "guild_member_role",
  values = {
    commander = 0,
    sergeant = 1,
    recruit = 2,
    apprentice = 3,
    coleader = 4
  }
})
value({
  name = "guild_create_currency",
  value = "gems"
})
value({
  name = "guild_max_min_fame",
  value = 13500
})
value({
  name = "guild_name_min_length",
  value = 3
})
value({
  name = "guild_name_max_length",
  value = 20
})
value({
  name = "guild_descr_max_length",
  value = 150
})
value({
  name = "guild_max_total_fame",
  value = 17400
})
value({
  name = "vip_level_to_enchant_max",
  value = 7
})
enum({
  name = "hex_state",
  values = {
    "conquered",
    "not_conquered",
    "reward_ready"
  }
})
value({
  name = "void_dust_id",
  value = 368
})
value({
  name = "shimmer_dust_id",
  value = 369
})
value({
  name = "primal_essence_id",
  value = 370
})
enum({
  name = "donate_type",
  values = {
    disabled = 0,
    "pack",
    "onetime",
    "subscribe",
    "special",
    "newbie",
    "month",
    "type_s",
    "artifact",
    "weekly_hero",
    "newbie_subscribe",
    "autoprolongation_subscribe",
    "offer_shop",
    "return_reward",
    "battle_pass",
    "event_sale",
    "special_high",
    "social_gift",
    "new_hero",
    "sale_day",
    "skin",
    "single_skin",
    "short_offer",
    "skin_artifact",
    "legend_pack",
    "repeat_legend_pack",
    "begin_booster",
    "choice_legend_pack",
    "collection",
    "fortune_pass",
    "tournament_pass",
    "choose_side",
    "newbie_alternate",
    "waterfall_offer",
    "guild_battle_pass",
    "vip_tree_pass",
    "choice_skin_pack",
    "rewards_road",
    "mine_pass",
    "money_box",
    "hammer_pass",
    "hammer_offer",
    "assignments_pass",
    "choice_pet",
    "campaign_bp",
    "energy_subscribe",
    "pet_sale",
    "legend_subscribe",
    "rune_pack",
    "vip_cache",
    "event_cache",
    "global_sale",
    "relic_sale",
    "start_offer",
    "cyber_pass",
    "cyber_offer",
    "treasure_pass",
    "bastion_pass",
    "bastion_offer",
    "money_box_newbie",
    "best_team",
    "champion_card",
    "fortune_offer",
    "team_offer",
    "stone_box",
    "clanwar_offer",
    "clanwar_pass",
    "eq_arena_pass",
    "eq_arena_pack",
    "valor_tree_pass",
    "start_offer_v2",
    "story_event_pass",
    "titans_pve_pass",
    "titan_pack",
    "titan_attack_pack",
    "start_titans",
    "titans_story_pass",
    "military_pass",
    "calendar_event_pass",
    "festive_pass",
    "festive_offer",
    "hike_event_pass",
    "hike_event_offer",
    "festive_presale",
    "he_pass",
    "he_offer",
    "legend_hero_offer",
    "action_offer",
    "newbie_pack",
    "tree_days_pack",
    "t_arena_pass",
    "t_arena_pack",
    "he_presale",
    "twiste_choose",
    "hero_deal",
    "bingo_pass",
    "titans_rune_pack",
    "titans_spark_pack",
    "return_offer",
    "depths_chaos_pass",
    "depths_hero_pack",
    "rewards_path",
    "week_of_gifts",
    "depths_chaos_quest_pass",
    "tutor_pack",
    "tutor_multy_pack",
    "soulstone_sale"
  }
})
enum({
  name = "donate_state",
  values = {
    disabled = 0,
    "available",
    "active"
  }
})
value({
  name = "reference_unit_hight",
  value = 80
})
enum({
  name = "drop_type",
  values = {
    unknown = 0,
    "item",
    "ench_item",
    "exp_item",
    "soul_stone",
    "hero",
    "hero_and_stones",
    "fragment_item",
    "garbage_item",
    "concrete_item",
    "month_hero",
    "month_hero_stones",
    "gems",
    "parts_item",
    "reel_item",
    "synthetics_item",
    "empty",
    "new_hero_stones",
    "relic",
    "tournament_tickets",
    "energy",
    "dungeon_coins",
    "relic_coins",
    "elixir",
    "legend_soul_stone",
    "attackpoints",
    "sign_chaos",
    "sign_order",
    "sign_nature",
    "sign_darkness",
    "sign_soul",
    "skin_coins_rnd3",
    "fortune_coins",
    "collection_item",
    "skin_coins_rnd",
    "skin",
    "skin_coins",
    "season_battle_progress",
    "skillpoints",
    "boss_attackpoints",
    "common_soul_stone",
    "common_soul_stone_rnd3",
    "personal_progress",
    "guild_progress",
    "mine_instrument",
    "hammer_instrument",
    "pet_soul_stone",
    "pet_coins",
    "pet_fragments",
    "rune_rnd",
    "spark_item",
    "cyber_item",
    "paragon_mana",
    "essence",
    "skin_rnd",
    "paragon_mana2",
    "titan_soul_stone",
    "legend_titan_soul_stone",
    "titan_spark",
    "elemental_stone",
    "titan_fragment",
    "titan_exp_item",
    "titan_attack",
    "elemental_stone_rnd",
    "synergy",
    "festive_item",
    "hike_tickets",
    "hike_points",
    "money",
    "he_attack",
    "bingo_skip",
    "chest",
    "titans_coins",
    "depths_chaos_coins",
    "depths_chaos_coins2",
    "depths_chaos_attack",
    "titans_rune_rnd",
    "titans_relic",
    "titans_sign_chaos",
    "titans_sign_nature",
    "titans_sign_order",
    "titans_sign_coins_rnd",
    "unic_soul_stone",
    "unic_titan_soul_stone",
    "legend_common_soul_stone",
    "legend_common_soul_stone_rnd3"
  }
})
enum({
  name = "newbie_offer_reward",
  values = {
    "chest",
    "resource",
    "action_quantum"
  }
})
value({
  name = "crystal_card_resubscribe_days",
  value = 3
})
value({
  name = "hero_equipment_slots",
  value = 6
})
enum({
  name = "mail_type",
  values = {
    invite_to_squad = 0,
    "default",
    "hero_donation_reward",
    "default_reward",
    "anonce",
    "guild",
    "bonus_card_end"
  }
})
enum({
  name = "server_scan_type",
  values = {
    none = 0,
    spaceport = 1,
    pvp_arena = 2,
    pvp_duel = 3,
    old_arena = 4,
    squad_expedition = 5,
    pvp_arena_autobot = 6,
    paragon = 7,
    eq_arena = 8,
    titans_arena = 9
  }
})
enum({
  name = "server_battle_state",
  values = {
    CREATED = 0,
    RED_CONNECTED = 1,
    ALL_CONNECTED = 2,
    BATTLE_STARTED = 3,
    BATTLE_DONE = 4,
    BATTLE_ENDED_PREMATURELY = 5,
    BATTLE_CHECKED = 6,
    FAKE_PREPAIRING = -100
  }
})
value({
  name = "item_count_limit",
  value = 165000
})
value({name = "gold_limit", value = 2100000000})
value({
  name = "energy_return_factor",
  value = 0.16666666666666666
})
value({
  name = "chat_messages_cost",
  value = 100
})
value({
  name = "chat_user_block_days",
  value = 1
})
value({
  name = "max_promote_level",
  value = 23
})
value({
  name = "drop_level_plus",
  value = 2
})
value({
  name = "request_item_cd",
  value = 25200
})
value({
  name = "request_item_expiration",
  value = 259200
})
value({
  name = "soul_stone_donate_points",
  value = 1
})
value({
  name = "transfer_item_team_exp",
  value = 4
})
value({
  name = "tutorial_gold_drop",
  value = 100
})
value({
  name = "color_enemy",
  value = "#FF8080"
})
value({name = "color_team", value = "#8080FF"})
value({
  name = "name_min_length",
  value = 3
})
enum({
  name = "chest_daily_state",
  values = {
    "active",
    "ready",
    "taken"
  }
})
value({
  name = "stars_for_real_review",
  value = 5
})
enum({
  name = "guild_chest_action_state",
  values = {
    active = 0,
    "complete",
    "chest_taken",
    "leave"
  }
})
enum({
  name = "guild_chest_state",
  values = {
    none = 0,
    "anonce",
    "collect_souls",
    "not_collected",
    "wait",
    "ready",
    "last",
    "taken"
  }
})
enum({
  name = "pve_boss_chest",
  values = {
    none = 0,
    "first",
    "other"
  }
})
value({
  name = "days_for_show_offline",
  value = 7
})
enum({
  name = "pair_chest_state",
  values = {disabled = 0, "available"}
})
enum({
  name = "expedition_opponent_type",
  values = {
    "squad",
    "island_guardian",
    "pve_boss"
  }
})
value({
  name = "max_storage_unit_skills",
  value = 7
})
enum({
  name = "subscription_chest_state",
  values = {
    disabled = 0,
    "available",
    "taken"
  }
})
value({
  name = "subscription_chest_id",
  value = 5
})
enum({
  name = "expedition_bonus_chest_state",
  values = {
    disabled = 0,
    "available",
    "collected",
    "not_member"
  }
})
enum({
  name = "artifact_action_state",
  values = {
    disabled = 0,
    "silent",
    "active"
  }
})
enum({
  name = "challenge_action_state",
  values = {
    disabled = 0,
    "anonce",
    "active",
    "finished"
  }
})
enum({
  name = "current_challenge_status",
  values = {
    disabled = 0,
    "plane",
    "starting",
    "active",
    "calculate",
    "finished"
  }
})
enum({
  name = "spaceport_complexity",
  values = {
    "normal",
    "hard",
    "expert"
  }
})
enum({
  name = "spaceport_scan_type",
  values = {"squad_old", "squad"}
})
value({
  name = "challenge_finish_restriction",
  value = 300
})
enum({
  name = "challenge_type",
  values = {"user", "guild"}
})
enum({
  name = "challenge_task_type",
  values = {add = 0, "spend"}
})
enum({
  name = "shop_slot_type",
  values = {
    item = 0,
    "chest",
    "relic",
    "collection_item",
    "cyber_item",
    "festive_item"
  }
})
enum({
  name = "relic_cube_state",
  values = {
    none = 0,
    "craft",
    "complete"
  }
})
enum({
  name = "valid_relic_tags",
  values = {
    "any",
    "dwarf",
    "elf",
    "fly",
    "ordu",
    "robot",
    "sea_guards",
    "unholy",
    "light",
    "hunter",
    "beast"
  }
})
enum({
  name = "valid_titans_relic_tags",
  values = {
    "any",
    "time",
    "void",
    "destiny",
    "shadow",
    "sun"
  }
})
enum({
  name = "offer_pack_reward_type",
  values = {
    "item_quality",
    "pair_chest",
    "skin_silver_shop",
    "skin_gold_shop",
    "skin_royal_shop",
    "instrument_chest"
  }
})
enum({
  name = "challenge_goal_state",
  values = {
    active = 0,
    "accept",
    "complete",
    "unavailable"
  }
})
enum({
  name = "challenge_result_state",
  values = {win = 0, "lose"}
})
enum({
  name = "extra_reward_type",
  extend = "reward_type",
  values = {
    pair_chest = 100,
    perk = 101,
    battle_pass_unlock = 102,
    skin_chest = 103,
    skin_silver_shop = 104,
    skin_gold_shop = 105,
    skin_royal_shop = 106,
    skillpoints = 107,
    season_battle_progress = 108,
    spaceport_attempts = 109,
    red_envelope = 110,
    legend_soul_stone_rnd = 111,
    rune_rnd = 112,
    paragon_attempts = 113,
    treasure_attempts = 114,
    soul_stone_rnd = 115,
    pet_soul_stone_rnd = 116,
    titan_soul_stone_rnd = 117,
    legend_titan_soul_stone_rnd = 118,
    titan_fragment_rnd = 119,
    common_soul_stone_rnd = 120,
    titans_rune_rnd = 121,
    unic_soul_stone_rnd = 122,
    unic_titan_soul_stone_rnd = 123
  }
})
enum({
  name = "red_envelope_type",
  values = {
    "gems",
    "pair_chest",
    "rnd_clanwar_perk"
  }
})
enum({
  name = "islands_mining_state",
  values = {
    none = 0,
    "empty",
    "active",
    "finished"
  }
})
value({
  name = "islands_mine_slots",
  value = 3
})
value({
  name = "hero_fields",
  value = {
    "exp",
    "level",
    "rank",
    "stars",
    "relic",
    "relic_tag",
    "relic_slot_1",
    "relic_slot_2",
    "equip1_id",
    "equip2_id",
    "equip3_id",
    "equip4_id",
    "equip5_id",
    "equip6_id",
    "equip1_level",
    "equip2_level",
    "equip3_level",
    "equip4_level",
    "equip5_level",
    "equip6_level",
    "skill1_level",
    "skill2_level",
    "skill3_level",
    "skill4_level",
    "skill5_level",
    "skill6_level",
    "skill7_level",
    "gender",
    "skin1_level",
    "skin2_level",
    "skin3_level",
    "skin4_level",
    "skin5_level",
    "skin6_level",
    "skin7_level",
    "skin8_level",
    "skin9_level",
    "skin10_level",
    "skin11_level",
    "skin12_level",
    "skin13_level",
    "skin14_level",
    "skin15_level",
    "skin16_level",
    "skin17_level",
    "skin18_level",
    "skin19_level",
    "skin20_level",
    "skin21_level",
    "skin22_level",
    "skin23_level",
    "skin24_level",
    "skin25_level",
    "skin26_level",
    "skin27_level",
    "skin28_level",
    "skin29_level",
    "skin30_level",
    "active_skin",
    "pet_id",
    "pet_connection_lv",
    "rune_1",
    "rune_2",
    "rune_3",
    "rune_4",
    "rune_5",
    "rune_6",
    "rune_7",
    "rune_8",
    "rune_9",
    "rune_10",
    "rune_11",
    "rune_12",
    "rune_13",
    "rune_14",
    "rune_15",
    "rune_16",
    "rune_17",
    "rune_18",
    "paragon",
    "potential",
    "titan_id",
    "titan_connection_lv",
    "resonance_level"
  }
})
enum({
  name = "islands_record",
  values = {
    none = 0,
    "resource",
    "revenge",
    "attack",
    "save",
    "looted",
    "revenge_looted"
  }
})
value({
  name = "return_reward_in_line",
  value = 4
})
enum({
  name = "tournament_battle_state",
  values = {
    none = 0,
    "started",
    "finished"
  }
})
enum({
  name = "trophy_road_reward_type",
  values = {"permanent", "seasonal"}
})
enum({
  name = "avatar_frame_type",
  values = {none = 0, "legend"}
})
enum({
  name = "valid_stone_tags",
  values = {
    "dwarf",
    "elf",
    "fly",
    "ordu",
    "robot",
    "sea_guards",
    "unholy",
    "light",
    "hunter",
    "beast"
  }
})
enum({
  name = "donate_activity_type",
  values = {
    none = 0,
    "old",
    "active",
    "all"
  }
})
enum({
  name = "guild_bp_reward_type",
  values = {"personal", "guild"}
})
value({
  name = "pet_fields",
  value = {
    "exp",
    "level",
    "rank",
    "stars",
    "skill1_level",
    "skill2_level",
    "skill3_level",
    "skill4_level",
    "skill5_level",
    "equip1_level",
    "equip2_level",
    "equip3_level",
    "equip4_level",
    "equip5_level",
    "equip6_level",
    "paragon"
  }
})
value({
  name = "max_pet_stars",
  value = 15
})
value({
  name = "max_pet_rank",
  value = 23
})
enum({
  name = "assignments_complexity",
  values = {
    none = 0,
    "easy",
    "normal",
    "hard"
  }
})
enum({
  name = "assignments_state",
  values = {
    none = 0,
    "generated",
    "accepted",
    "completed",
    "rotten",
    "rewarded"
  }
})
enum({
  name = "assignments_summon_type",
  values = {
    "common",
    "rare",
    "epic"
  }
})
value({
  name = "hero_runes_count",
  value = 18
})
enum({
  name = "generate_type",
  values = {
    none = 0,
    "hero",
    "pet",
    "relic",
    "skin",
    "item",
    "good_item"
  }
})
enum({
  name = "paragon_opponent_type",
  values = {
    none = 0,
    "common",
    "rare"
  }
})
value({
  name = "paragon_common_enemy",
  value = 5
})
value({
  name = "paragon_rare_enemy",
  value = 3
})
enum({
  name = "valid_battle_tags",
  values = {
    "dwarf",
    "elf",
    "ordu",
    "robot",
    "sea_guards",
    "unholy",
    "light",
    "hunter",
    "beast"
  }
})
enum({
  name = "treasure_reward_type",
  values = {
    common = 0,
    "special",
    "black_spot"
  }
})
value({
  name = "bastion_battles_count",
  value = 3
})
enum({
  name = "clanwar_state",
  values = {
    disabled = 0,
    "wait",
    "anonce",
    "prepare",
    "group_search",
    "battle",
    "finished"
  }
})
enum({
  name = "clanwar_role",
  values = {
    disabled = 0,
    "warrior",
    "leader",
    "master"
  }
})
value({
  name = "clanwar_squads_count",
  value = 10
})
value({
  name = "clanwar_heroes_squads_count",
  value = 8
})
value({
  name = "clanwar_titans_squads_count",
  value = 2
})
value({
  name = "clanwar_legend_squads_count",
  value = 2
})
value({
  name = "clanwar_max_perks",
  value = 5
})
enum({
  name = "clanwar_zone_state",
  values = {
    none = 0,
    "defended",
    "boss",
    "looted"
  }
})
enum({
  name = "eq_arena_point_type",
  values = {"common", "gold"}
})
value({
  name = "max_titan_stars",
  value = 10
})
value({
  name = "max_titan_rank",
  value = 6
})
value({
  name = "titan_fields",
  value = {
    "exp",
    "level",
    "rank",
    "stars",
    "equip1_id",
    "equip2_id",
    "equip3_id",
    "equip1_level",
    "equip2_level",
    "equip3_level",
    "equip1_star",
    "equip2_star",
    "equip3_star",
    "skill1_level",
    "skill2_level",
    "skill3_level",
    "skill4_level",
    "skill5_level",
    "skill6_level",
    "skill7_level",
    "paragon",
    "relic",
    "relic_tag",
    "rune_1",
    "rune_2",
    "rune_3",
    "rune_4",
    "rune_5",
    "rune_6",
    "rune_7",
    "rune_8",
    "rune_9",
    "rune_10",
    "rune_11",
    "rune_12",
    "rune_13",
    "rune_14",
    "rune_15",
    "rune_16",
    "rune_17",
    "rune_18",
    "rune_19",
    "rune_20",
    "rune_21",
    "rune_22",
    "rune_23",
    "rune_24",
    "active_skin",
    "skin1_level",
    "skin2_level",
    "skin3_level",
    "skin4_level",
    "skin5_level",
    "skin6_level",
    "skin7_level",
    "skin8_level",
    "skin9_level",
    "skin10_level"
  }
})
enum({
  name = "titan_item_type",
  values = {
    none = 0,
    "class",
    "element",
    "special"
  }
})
enum({
  name = "titans_map_point_type",
  values = {
    "common",
    "security",
    "guard",
    "titans",
    "double_boss",
    "main_boss"
  }
})
enum({
  name = "titans_pve_complexity",
  values = {
    easy = 1,
    norm = 2,
    hard = 3,
    expert = 4
  }
})
enum({
  name = "elemental_stones",
  values = {
    "time",
    "void",
    "destiny",
    "shadow",
    "sun"
  }
})
value({
  name = "titan_runes_count",
  value = 24
})
