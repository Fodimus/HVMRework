local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.battle.hero"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.hero"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.pet"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.random"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.battle.unit"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "loader.protocol"
L8_1 = L8_1(L9_1)
L9_1 = L0_1.class
L9_1 = L9_1()
L10_1 = 50

function L11_1(A0_2, A1_2)
  local L2_2, L3_2
  A0_2._ctx = A1_2
  L3_2 = A0_2
  L2_2 = A0_2.reset_cache
  L2_2(L3_2)
end

L9_1._init = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.rebuild_font_icon
  L1_2(L2_2)
end

L9_1.on_ctx_changed = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L1_2 = A0_2.rebuild_font
  if L1_2 then
    return
  end
  A0_2.rebuild_font = true
  L2_2 = A0_2
  L1_2 = A0_2.get_action_info
  L3_2 = A0_2._ctx
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L3_2(L4_2)
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
  L2_2 = L1_2.active
  if L2_2 then
    L2_2 = L1_2.current_season
    if L2_2 then
      goto lbl_18
    end
  end
  do return end
  ::lbl_18::
  L2_2 = L1_2.current_season
  L2_2 = L2_2.presale_reskin
  if L2_2 == "common" then
    return
  end
  L3_2 = images
  L3_2 = L3_2.icons
  L3_2 = L3_2.currency
  L4_2 = "he_attack_"
  L5_2 = L2_2
  L6_2 = "_font"
  L4_2 = L4_2 .. L5_2 .. L6_2
  L3_2 = L3_2[L4_2]
  if L3_2 then
    L4_2 = images
    L5_2 = L4_2
    L4_2 = L4_2.get_font_data
    L6_2 = "he_attack"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = {}
    L5_2.code = 9749
    L5_2.image = L3_2
    L6_2 = L3_2.Width
    L7_2 = L3_2.Hotspot
    L7_2 = L7_2.x
    L7_2 = 2 * L7_2
    L6_2 = L6_2 - L7_2
    L5_2.advance = L6_2
    L5_2.fonts = L4_2
    L6_2 = ipairs
    L7_2 = L5_2.fonts
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L11_2 = L10_2
      L12_2 = L5_2.image
      L13_2 = L5_2.advance
      L14_2 = type
      L15_2 = L10_2
      L14_2 = L14_2(L15_2)
      if L14_2 == "table" then
        L11_2 = L10_2[1]
        L15_2 = L12_2
        L14_2 = L12_2.Clone
        L14_2 = L14_2(L15_2)
        L12_2 = L14_2
        L15_2 = L12_2
        L14_2 = L12_2.SetSize
        L16_2 = L12_2.Width
        L17_2 = L10_2[2]
        L16_2 = L16_2 * L17_2
        L17_2 = L12_2.Height
        L18_2 = L10_2[2]
        L17_2 = L17_2 * L18_2
        L14_2(L15_2, L16_2, L17_2)
        L14_2 = L10_2[2]
        L13_2 = L13_2 * L14_2
      end
      L15_2 = L11_2
      L14_2 = L11_2.SetCharImage
      L16_2 = L5_2.code
      L17_2 = L12_2
      L18_2 = L13_2
      L14_2(L15_2, L16_2, L17_2, L18_2)
    end
  end
end

L9_1.rebuild_font_icon = L11_1

function L11_1(A0_2)
  local L1_2
  L1_2 = {}
  A0_2._opponents = L1_2
  L1_2 = {}
  A0_2._mercenary_max_gs = L1_2
  L1_2 = {}
  A0_2._mercenary_gs = L1_2
end

L9_1.reset_cache = L11_1

function L11_1(A0_2)
  local L1_2
  L1_2 = A0_2._ctx
  L1_2 = L1_2.model
  L1_2 = L1_2.actions
  L1_2 = L1_2.hero_event
  return L1_2
end

L9_1.get_model = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_model
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2
  L2_2 = L2_2.is_active
  L4_2 = A1_2
  return L2_2(L3_2, L4_2)
end

L9_1.action_is_active = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.get_model
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2
  L2_2 = L2_2.get_info
  L4_2 = A1_2 or L4_2
  if not A1_2 then
    L4_2 = A0_2._ctx
    L5_2 = L4_2
    L4_2 = L4_2.server_time
    L4_2 = L4_2(L5_2)
  end
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.action_info = L2_2
  return L2_2
end

L9_1.get_action_info = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A0_2
  L3_2 = A0_2.action_is_active
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L3_2 = A0_2.action_info
    if not L3_2 then
      L4_2 = A0_2
      L3_2 = A0_2.get_action_info
      L5_2 = A2_2
      L3_2 = L3_2(L4_2, L5_2)
    end
    L4_2 = L3_2.current_season
    L4_2 = L4_2.hero_id
    L4_2 = L4_2 == A1_2
    L5_2 = L3_2.current_season
    L5_2 = L5_2.reskin
    return L4_2, L5_2
  end
end

L9_1.hero_in_action = L11_1

function L11_1()
  local L0_2, L1_2
  L0_2 = {}
  L1_2 = TRSTR
  L1_2 = L1_2.OPPONENT
  L0_2.name = L1_2
  L0_2.level = 0
  L0_2.vip_level = 0
  L0_2.skip_guild_name = true
  return L0_2
end

L9_1.get_defoult_player = L11_1

function L11_1()
  local L0_2, L1_2
  L0_2 = L2_1.pvp_arena_leagues
  L0_2 = L0_2.by_id_sorted
  L1_2 = #L0_2
  L1_2 = L0_2[L1_2]
  L1_2 = L1_2.id
  return L1_2
end

L9_1.get_max_arena = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A1_2.id
  L3_2 = A0_2._opponents
  if L3_2 then
    L3_2 = A0_2._opponents
    L3_2 = L3_2[L2_2]
    if L3_2 then
      L3_2 = A0_2._opponents
      L3_2 = L3_2[L2_2]
      L5_2 = A0_2
      L4_2 = A0_2.check_old_opponent
      L6_2 = L3_2
      L4_2 = L4_2(L5_2, L6_2)
      if L4_2 then
        L6_2 = A0_2
        L5_2 = A0_2.load_units_hp_mp
        L7_2 = L3_2
        L5_2(L6_2, L7_2)
        return L3_2
      else
        L5_2 = log
        L5_2 = L5_2.info
        L6_2 = "[hero_event] wrong opponent in cache"
        L5_2(L6_2)
      end
    end
  end
  L3_2 = A0_2._ctx
  L3_2 = L3_2.model
  L3_2 = L3_2.hero_event_enemy_map
  L3_2 = L3_2.state
  L3_2 = L3_2.generate_seed
  L4_2 = A0_2._ctx
  L4_2 = L4_2.model
  L4_2 = L4_2.actions
  L4_2 = L4_2.hero_event
  L4_2 = L4_2.full_resets
  L5_2 = 100500 * L2_2
  L5_2 = L3_2 + L5_2
  L6_2 = L4_2 * 123
  L5_2 = L5_2 + L6_2
  L6_2 = L6_1
  L7_2 = L5_2
  L6_2 = L6_2(L7_2)
  L7_2 = A1_2.type
  if L7_2 == "common" then
    L8_2 = A0_2
    L7_2 = A0_2.generate_common_opponent
    L9_2 = A1_2
    L10_2 = L6_2
    return L7_2(L8_2, L9_2, L10_2)
  else
    L7_2 = A1_2.type
    if L7_2 ~= "boss" then
      L7_2 = A1_2.type
      if L7_2 ~= "main_boss" then
        goto lbl_62
      end
    end
    L8_2 = A0_2
    L7_2 = A0_2.generate_boss_opponent
    L9_2 = A1_2
    L10_2 = L6_2
    return L7_2(L8_2, L9_2, L10_2)
  end
  ::lbl_62::
end

L9_1.get_opponent = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2, L34_2, L35_2, L36_2, L37_2, L38_2, L39_2, L40_2, L41_2, L42_2, L43_2, L44_2, L45_2, L46_2, L47_2, L48_2, L49_2, L50_2, L51_2, L52_2, L53_2, L54_2
  L3_2 = L7_1.modify
  L4_2 = A1_2.id
  L5_2 = A0_2._ctx
  L5_2 = L5_2.model
  L5_2 = L5_2.hero_event_enemy_map
  L5_2 = L5_2.state
  L5_2 = L5_2.generate_seed
  L6_2 = A0_2._ctx
  L6_2 = L6_2.model
  L6_2 = L6_2.hero_event_enemy_map
  L6_2 = L6_2.state
  L6_2 = L6_2.team_level
  L7_2 = require
  L8_2 = "utils.unit_utils"
  L7_2 = L7_2(L8_2)
  L8_2 = A1_2.generate_info
  L9_2 = nil
  L10_2 = ipairs
  L11_2 = L8_2.params
  L11_2 = L11_2.by_num_sorted
  L10_2, L11_2, L12_2 = L10_2(L11_2)
  for L13_2, L14_2 in L10_2, L11_2, L12_2 do
    L15_2 = L14_2.level_to
    if not L15_2 then
      L9_2 = L14_2
    else
      L15_2 = L14_2.level_to
      if L6_2 <= L15_2 then
        L9_2 = L14_2
        break
      end
    end
  end
  L10_2 = {}
  L11_2 = {}
  L12_2 = {}
  L13_2 = A1_2.type
  L10_2.type = L13_2
  L13_2 = L8_2.waves
  L10_2.waves = L13_2
  L13_2 = L8_2.time
  L10_2.battle_time = L13_2
  L14_2 = A2_2
  L13_2 = A2_2.random_element
  L15_2 = L2_1.hero_event_settings
  L15_2 = L15_2.battle_backgrounds
  L13_2 = L13_2(L14_2, L15_2)
  L10_2.bg = L13_2
  L13_2 = L9_1.get_defoult_player
  L13_2 = L13_2()
  L10_2.user = L13_2
  L13_2 = {}
  L10_2.teams = L13_2
  L10_2.id = L4_2
  L13_2 = {}
  L14_2 = L0_1.str_round
  L15_2 = L3_2
  L16_2 = 1
  L17_2 = L9_2.hp_mod
  if not L17_2 then
    L17_2 = 100
  end
  L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2, L34_2, L35_2, L36_2, L37_2, L38_2, L39_2, L40_2, L41_2, L42_2, L43_2, L44_2, L45_2, L46_2, L47_2, L48_2, L49_2, L50_2, L51_2, L52_2, L53_2, L54_2 = L15_2(L16_2, L17_2)
  L14_2 = L14_2(L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2, L34_2, L35_2, L36_2, L37_2, L38_2, L39_2, L40_2, L41_2, L42_2, L43_2, L44_2, L45_2, L46_2, L47_2, L48_2, L49_2, L50_2, L51_2, L52_2, L53_2, L54_2)
  L13_2.hp_mod = L14_2
  L14_2 = L0_1.str_round
  L15_2 = L3_2
  L16_2 = 1
  L17_2 = L9_2.dmg_mod
  if not L17_2 then
    L17_2 = 100
  end
  L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2, L34_2, L35_2, L36_2, L37_2, L38_2, L39_2, L40_2, L41_2, L42_2, L43_2, L44_2, L45_2, L46_2, L47_2, L48_2, L49_2, L50_2, L51_2, L52_2, L53_2, L54_2 = L15_2(L16_2, L17_2)
  L14_2 = L14_2(L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2, L34_2, L35_2, L36_2, L37_2, L38_2, L39_2, L40_2, L41_2, L42_2, L43_2, L44_2, L45_2, L46_2, L47_2, L48_2, L49_2, L50_2, L51_2, L52_2, L53_2, L54_2)
  L13_2.pd_mod = L14_2
  L10_2.mod_config = L13_2
  L13_2 = L9_2.arena_from
  if not L13_2 then
    L13_2 = 1
  end
  L14_2 = L9_2.arena_to
  if not L14_2 or L14_2 <= 0 then
    L15_2 = L9_1.get_max_arena
    L15_2 = L15_2()
    L14_2 = L15_2
  end
  L15_2 = L9_2.team_count
  L16_2 = math
  L16_2 = L16_2.floor
  L17_2 = A1_2.rate
  L17_2 = L6_2 * L17_2
  L16_2 = L16_2(L17_2)
  L17_2 = L2_1.team_levels
  L17_2 = L17_2.by_level_sorted
  L17_2 = #L17_2
  if L16_2 > L17_2 then
    L16_2 = L17_2
  end
  L18_2 = A0_2._ctx
  L19_2 = L18_2
  L18_2 = L18_2.server_time
  L18_2 = L18_2(L19_2)
  L19_2 = L9_2.legend_min
  L20_2 = L9_2.legend_max
  L22_2 = A2_2
  L21_2 = A2_2.random
  L23_2 = L19_2 or L23_2
  if not L19_2 then
    L23_2 = 0
  end
  L24_2 = L20_2 or L24_2
  if not L20_2 then
    L24_2 = 0
  end
  L21_2 = L21_2(L22_2, L23_2, L24_2)
  L22_2 = L9_2.unic_min
  L23_2 = L9_2.unic_max
  L25_2 = A2_2
  L24_2 = A2_2.random
  L26_2 = L22_2 or L26_2
  if not L22_2 then
    L26_2 = 0
  end
  L27_2 = L23_2 or L27_2
  if not L23_2 then
    L27_2 = 0
  end
  L24_2 = L24_2(L25_2, L26_2, L27_2)
  L25_2 = L13_2
  L26_2 = L14_2
  L27_2 = 1
  for L28_2 = L25_2, L26_2, L27_2 do
    L29_2 = ipairs
    L30_2 = L2_1._heroes_by_league
    L30_2 = L30_2[L28_2]
    if not L30_2 then
      L30_2 = {}
    end
    L29_2, L30_2, L31_2 = L29_2(L30_2)
    for L32_2, L33_2 in L29_2, L30_2, L31_2 do
      L34_2 = L7_2.is_unit_active
      L35_2 = L33_2
      L36_2 = L5_2
      L34_2 = L34_2(L35_2, L36_2)
      if L34_2 then
        L34_2 = L7_2.is_premium
        L35_2 = L33_2.id
        L34_2 = L34_2(L35_2)
        if not L34_2 then
          L34_2 = table
          L34_2 = L34_2.insert
          L35_2 = L11_2
          L36_2 = L33_2
          L34_2(L35_2, L36_2)
          L34_2 = table
          L34_2 = L34_2.insert
          L35_2 = L12_2
          L36_2 = L33_2
          L34_2(L35_2, L36_2)
        end
      end
    end
  end
  L25_2 = L7_2.get_legend_list
  L26_2 = L5_2
  L25_2 = L25_2(L26_2)
  L26_2 = L0_1.copy_list
  L27_2 = L25_2
  L26_2 = L26_2(L27_2)
  L27_2 = {}
  L28_2 = {}
  L29_2 = L13_2
  L30_2 = L14_2
  L31_2 = 1
  for L32_2 = L29_2, L30_2, L31_2 do
    L33_2 = ipairs
    L34_2 = L2_1._pets_by_league
    L34_2 = L34_2[L32_2]
    if not L34_2 then
      L34_2 = {}
    end
    L33_2, L34_2, L35_2 = L33_2(L34_2)
    for L36_2, L37_2 in L33_2, L34_2, L35_2 do
      L38_2 = L7_2.is_unit_active
      L39_2 = L37_2
      L40_2 = L5_2
      L38_2 = L38_2(L39_2, L40_2)
      if L38_2 then
        L38_2 = table
        L38_2 = L38_2.insert
        L39_2 = L27_2
        L40_2 = L37_2
        L38_2(L39_2, L40_2)
        L38_2 = table
        L38_2 = L38_2.insert
        L39_2 = L28_2
        L40_2 = L37_2
        L38_2(L39_2, L40_2)
      end
    end
  end
  L29_2 = {}
  L30_2 = {}
  L31_2 = {}
  if 0 < L24_2 then
    L32_2 = L7_2.get_unic_list
    L33_2 = L5_2
    L32_2 = L32_2(L33_2)
    L29_2 = L32_2
    L32_2 = ipairs
    L33_2 = L29_2 or L33_2
    if not L29_2 then
      L33_2 = {}
    end
    L32_2, L33_2, L34_2 = L32_2(L33_2)
    for L35_2, L36_2 in L32_2, L33_2, L34_2 do
      L37_2 = dh_model
      L38_2 = L37_2
      L37_2 = L37_2.unit_is_available
      L39_2 = L36_2
      L37_2 = L37_2(L38_2, L39_2)
      if L37_2 then
        L37_2 = table
        L37_2 = L37_2.insert
        L38_2 = L30_2
        L39_2 = L36_2
        L37_2(L38_2, L39_2)
      end
    end
  end
  L32_2 = L0_1.copy_list
  L33_2 = L30_2
  L32_2 = L32_2(L33_2)
  L33_2 = {}
  L34_2 = 1
  L35_2 = L8_2.waves
  L36_2 = 1
  for L37_2 = L34_2, L35_2, L36_2 do
    L38_2 = L15_2
    L39_2 = {}
    if 0 < L21_2 then
      L40_2 = math
      L40_2 = L40_2.min
      L41_2 = L21_2
      L42_2 = L38_2
      L40_2 = L40_2(L41_2, L42_2)
      L21_2 = L40_2
      L40_2 = #L25_2
      if L21_2 > L40_2 then
        L40_2 = L0_1.copy_list
        L41_2 = L26_2
        L40_2 = L40_2(L41_2)
        L25_2 = L40_2
      end
      L40_2 = 1
      L41_2 = L21_2
      L42_2 = 1
      for L43_2 = L40_2, L41_2, L42_2 do
        L45_2 = A2_2
        L44_2 = A2_2.random
        L46_2 = 1
        L47_2 = #L25_2
        L44_2 = L44_2(L45_2, L46_2, L47_2)
        L45_2 = L25_2[L44_2]
        L46_2 = table
        L46_2 = L46_2.remove
        L47_2 = L25_2
        L48_2 = L44_2
        L46_2(L47_2, L48_2)
        L46_2 = L4_1.get_ideal
        L47_2 = L45_2
        L48_2 = L16_2
        L46_2 = L46_2(L47_2, L48_2)
        L48_2 = A2_2
        L47_2 = A2_2.random
        L49_2 = L9_2.stars_min
        L50_2 = L9_2.stars_max
        L47_2 = L47_2(L48_2, L49_2, L50_2)
        L46_2.stars = L47_2
        L46_2.selected_at = L18_2
        L47_2 = L9_2.skins
        if L47_2 then
          L47_2 = L9_1.add_skins_to_hero
          L48_2 = L46_2
          L49_2 = L9_2
          L50_2 = A2_2
          L51_2 = L33_2
          L47_2(L48_2, L49_2, L50_2, L51_2)
        end
        L47_2 = L9_2.runes
        if L47_2 then
          L47_2 = L9_1.add_runes_to_hero
          L48_2 = L46_2
          L49_2 = L9_2
          L50_2 = A2_2
          L47_2(L48_2, L49_2, L50_2)
        end
        L47_2 = table
        L47_2 = L47_2.insert
        L48_2 = L39_2
        L49_2 = L46_2
        L47_2(L48_2, L49_2)
        L47_2 = table
        L47_2 = L47_2.insert
        L48_2 = L33_2
        L49_2 = L2_1
        L50_2 = L49_2
        L49_2 = L49_2.get_unit_icon
        L51_2 = L46_2.id
        L49_2, L50_2, L51_2, L52_2, L53_2, L54_2 = L49_2(L50_2, L51_2)
        L47_2(L48_2, L49_2, L50_2, L51_2, L52_2, L53_2, L54_2)
      end
      L38_2 = L38_2 - L21_2
    end
    if 0 < L24_2 and 0 < L38_2 then
      L40_2 = math
      L40_2 = L40_2.min
      L41_2 = L24_2
      L42_2 = L38_2
      L40_2 = L40_2(L41_2, L42_2)
      L24_2 = L40_2
      L40_2 = #L32_2
      if L24_2 > L40_2 then
        L24_2 = #L32_2
      end
      L40_2 = #L30_2
      if L24_2 > L40_2 then
        L40_2 = L0_1.copy_list
        L41_2 = L32_2
        L40_2 = L40_2(L41_2)
        L30_2 = L40_2
      end
      L40_2 = 1
      L41_2 = L24_2
      L42_2 = 1
      for L43_2 = L40_2, L41_2, L42_2 do
        L45_2 = A2_2
        L44_2 = A2_2.random
        L46_2 = 1
        L47_2 = #L30_2
        L44_2 = L44_2(L45_2, L46_2, L47_2)
        L45_2 = L30_2[L44_2]
        L46_2 = table
        L46_2 = L46_2.remove
        L47_2 = L30_2
        L48_2 = L44_2
        L46_2(L47_2, L48_2)
        L46_2 = L4_1.get_ideal
        L47_2 = L45_2
        L48_2 = L16_2
        L46_2 = L46_2(L47_2, L48_2)
        L48_2 = A2_2
        L47_2 = A2_2.random
        L49_2 = L9_2.stars_min
        L50_2 = L9_2.stars_max
        L47_2 = L47_2(L48_2, L49_2, L50_2)
        L46_2.stars = L47_2
        L46_2.selected_at = L18_2
        L47_2 = L9_2.skins
        if L47_2 then
          L47_2 = L9_1.add_skins_to_hero
          L48_2 = L46_2
          L49_2 = L9_2
          L50_2 = A2_2
          L51_2 = L33_2
          L47_2(L48_2, L49_2, L50_2, L51_2)
        end
        L47_2 = L9_2.runes
        if L47_2 then
          L47_2 = L9_1.add_runes_to_hero
          L48_2 = L46_2
          L49_2 = L9_2
          L50_2 = A2_2
          L47_2(L48_2, L49_2, L50_2)
        end
        L47_2 = table
        L47_2 = L47_2.insert
        L48_2 = L39_2
        L49_2 = L46_2
        L47_2(L48_2, L49_2)
        L47_2 = table
        L47_2 = L47_2.insert
        L48_2 = L33_2
        L49_2 = L2_1
        L50_2 = L49_2
        L49_2 = L49_2.get_unit_icon
        L51_2 = L46_2.id
        L49_2, L50_2, L51_2, L52_2, L53_2, L54_2 = L49_2(L50_2, L51_2)
        L47_2(L48_2, L49_2, L50_2, L51_2, L52_2, L53_2, L54_2)
      end
      L38_2 = L38_2 - L24_2
    end
    L40_2 = #L11_2
    if L38_2 > L40_2 then
      L40_2 = L0_1.copy_list
      L41_2 = L12_2
      L40_2 = L40_2(L41_2)
      L11_2 = L40_2
    end
    L40_2 = 1
    L41_2 = L38_2
    L42_2 = 1
    for L43_2 = L40_2, L41_2, L42_2 do
      L45_2 = A2_2
      L44_2 = A2_2.random
      L46_2 = 1
      L47_2 = #L11_2
      L44_2 = L44_2(L45_2, L46_2, L47_2)
      L45_2 = L11_2[L44_2]
      L46_2 = table
      L46_2 = L46_2.remove
      L47_2 = L11_2
      L48_2 = L44_2
      L46_2(L47_2, L48_2)
      L46_2 = L4_1.get_ideal
      L47_2 = L45_2.id
      L48_2 = L16_2
      L46_2 = L46_2(L47_2, L48_2)
      L48_2 = A2_2
      L47_2 = A2_2.random
      L49_2 = L9_2.stars_min
      L50_2 = L9_2.stars_max
      L47_2 = L47_2(L48_2, L49_2, L50_2)
      L46_2.stars = L47_2
      L46_2.selected_at = L18_2
      L47_2 = L9_2.skins
      if L47_2 then
        L47_2 = L9_1.add_skins_to_hero
        L48_2 = L46_2
        L49_2 = L9_2
        L50_2 = A2_2
        L51_2 = L33_2
        L47_2(L48_2, L49_2, L50_2, L51_2)
      else
        L47_2 = L2_1.skins
        L47_2 = L47_2.by_hero_id
        L48_2 = L46_2.id
        L47_2 = L47_2[L48_2]
        L48_2 = nil
        L49_2 = ipairs
        L50_2 = L47_2
        L49_2, L50_2, L51_2 = L49_2(L50_2)
        for L52_2, L53_2 in L49_2, L50_2, L51_2 do
          L54_2 = L53_2.is_default
          if L54_2 then
            L48_2 = L53_2.id
            break
          end
        end
        L46_2.active_skin = L48_2
      end
      L47_2 = L9_2.runes
      if L47_2 then
        L47_2 = L9_1.add_runes_to_hero
        L48_2 = L46_2
        L49_2 = L9_2
        L50_2 = A2_2
        L47_2(L48_2, L49_2, L50_2)
      end
      L47_2 = table
      L47_2 = L47_2.insert
      L48_2 = L39_2
      L49_2 = L46_2
      L47_2(L48_2, L49_2)
      L47_2 = table
      L47_2 = L47_2.insert
      L48_2 = L33_2
      L49_2 = L2_1
      L50_2 = L49_2
      L49_2 = L49_2.get_unit_icon
      L51_2 = L46_2.id
      L49_2, L50_2, L51_2, L52_2, L53_2, L54_2 = L49_2(L50_2, L51_2)
      L47_2(L48_2, L49_2, L50_2, L51_2, L52_2, L53_2, L54_2)
    end
    L40_2 = L9_2.pets
    if L40_2 then
      L40_2 = L27_2[1]
      if not L40_2 then
        L40_2 = L0_1.copy_list
        L41_2 = L28_2
        L40_2 = L40_2(L41_2)
        L27_2 = L40_2
      end
      L41_2 = A2_2
      L40_2 = A2_2.random
      L42_2 = 1
      L43_2 = #L27_2
      L40_2 = L40_2(L41_2, L42_2, L43_2)
      L41_2 = L27_2[L40_2]
      L42_2 = table
      L42_2 = L42_2.remove
      L43_2 = L27_2
      L44_2 = L40_2
      L42_2(L43_2, L44_2)
      L42_2 = L5_1.get_ideal
      L43_2 = L41_2.id
      L44_2 = L16_2
      L42_2 = L42_2(L43_2, L44_2)
      L44_2 = A2_2
      L43_2 = A2_2.random
      L45_2 = L9_2.stars_min
      L46_2 = L9_2.stars_max
      L43_2 = L43_2(L44_2, L45_2, L46_2)
      L42_2.stars = L43_2
      L42_2.selected_at = L18_2
      L43_2 = table
      L43_2 = L43_2.insert
      L44_2 = L39_2
      L45_2 = L42_2
      L43_2(L44_2, L45_2)
      L43_2 = table
      L43_2 = L43_2.insert
      L44_2 = L33_2
      L45_2 = L41_2.name
      L43_2(L44_2, L45_2)
    end
    L40_2 = L10_2.teams
    L40_2[L37_2] = L39_2
  end
  L34_2 = L10_2.user
  L36_2 = A2_2
  L35_2 = A2_2.random_element
  L37_2 = L33_2
  L35_2 = L35_2(L36_2, L37_2)
  L34_2.avatar = L35_2
  L34_2 = L10_2.user
  L34_2.level = L16_2
  L35_2 = A0_2
  L34_2 = A0_2.load_units_hp_mp
  L36_2 = L10_2
  L34_2(L35_2, L36_2)
  L34_2 = A0_2._opponents
  L34_2[L4_2] = L10_2
  return L10_2
end

L9_1.generate_common_opponent = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = L7_1.modify
  L5_2 = A0_2
  L4_2 = A0_2.generate_common_opponent
  L6_2 = A1_2
  L7_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = A1_2.generate_info
  L6_2 = L4_2.waves
  L7_2 = L4_2.teams
  L7_2 = L7_2[L6_2]
  L8_2 = L7_2[1]
  L8_2.is_boss = true
  L9_2 = L4_2.mod_config
  L9_2 = L9_2.hp_mod
  if not L9_2 then
    L9_2 = 1
  end
  L10_2 = L4_2.mod_config
  L10_2 = L10_2.pd_mod
  if not L10_2 then
    L10_2 = 1
  end
  L11_2 = {}
  L12_2 = L0_1.str_round
  L13_2 = L3_2
  L14_2 = 1
  L15_2 = L5_2.boss_hp_mod
  if not L15_2 then
    L15_2 = 100
  end
  L13_2 = L13_2(L14_2, L15_2)
  L14_2 = L9_2 - 1
  L13_2 = L13_2 + L14_2
  L12_2 = L12_2(L13_2)
  L11_2.hp_mod = L12_2
  L12_2 = L0_1.str_round
  L13_2 = L3_2
  L14_2 = 1
  L15_2 = L5_2.boss_dmg_mod
  if not L15_2 then
    L15_2 = 100
  end
  L13_2 = L13_2(L14_2, L15_2)
  L14_2 = L10_2 - 1
  L13_2 = L13_2 + L14_2
  L12_2 = L12_2(L13_2)
  L11_2.pd_mod = L12_2
  L11_2.size_mod = 1.5
  L11_2.boss_wave = L6_2
  L4_2.boss_config = L11_2
  L11_2 = L8_2.active_skin
  if L11_2 then
    L12_2 = L2_1.skins
    L12_2 = L12_2.by_id
    L12_2 = L12_2[L11_2]
    L13_2 = L4_2.user
    L14_2 = L12_2.icon
    L13_2.avatar = L14_2
  else
    L12_2 = L4_2.user
    L13_2 = L2_1
    L14_2 = L13_2
    L13_2 = L13_2.get_unit_icon
    L15_2 = L8_2.id
    L13_2 = L13_2(L14_2, L15_2)
    L12_2.avatar = L13_2
  end
  return L4_2
end

L9_1.generate_boss_opponent = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.name
  if L2_2 == "reset_cooldown" then
    L2_2 = A1_2.args
    L2_2 = L2_2.type
    L3_2 = A1_2.args
    L3_2 = L3_2.category
    if L3_2 == "he" and (L2_2 == "restart" or L2_2 == "upgrade") then
      L4_2 = log
      L4_2 = L4_2.info
      L5_2 = "[hero_event] reset cache by cmd"
      L4_2(L5_2)
      L5_2 = A0_2
      L4_2 = A0_2.reset_cache
      L4_2(L5_2)
    end
  else
    L2_2 = A1_2.name
    if L2_2 == "start_action" then
      L2_2 = A1_2.args
      L2_2 = L2_2.action
      if L2_2 == "hero_event" then
        A0_2.rebuild_font = nil
        L3_2 = A0_2
        L2_2 = A0_2.rebuild_font_icon
        L2_2(L3_2)
      end
    end
  end
end

L9_1.process_cmd_result = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = 1
  L3_2 = A1_2.waves
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = A1_2.teams
    L6_2 = L6_2[L5_2]
    if not L6_2 then
      L7_2 = false
      return L7_2
    else
      L7_2 = nil
      L8_2 = ipairs
      L9_2 = L6_2
      L8_2, L9_2, L10_2 = L8_2(L9_2)
      for L11_2, L12_2 in L8_2, L9_2, L10_2 do
        L13_2 = L2_1.units
        L13_2 = L13_2.by_id
        L14_2 = L12_2.id
        L13_2 = L13_2[L14_2]
        L14_2 = L13_2.unit_type
        L15_2 = L1_1.unit_type
        L15_2 = L15_2.pet
        if L14_2 ~= L15_2 then
          L7_2 = true
        end
      end
      if not L7_2 then
        L8_2 = false
        return L8_2
      end
    end
  end
  L2_2 = true
  return L2_2
end

L9_1.check_old_opponent = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L2_2 = A0_2._ctx
  L2_2 = L2_2.model
  L2_2 = L2_2.hero_event_enemy_map
  L3_2 = A1_2.id
  L3_2 = L2_2[L3_2]
  L4_2 = L3_2
  L3_2 = L3_2.dump
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2.is_completed
  if L4_2 then
    L4_2 = 1
    L5_2 = A1_2.teams
    L5_2 = #L5_2
    L6_2 = 1
    for L7_2 = L4_2, L5_2, L6_2 do
      L8_2 = A1_2.teams
      L8_2 = L8_2[L7_2]
      L9_2 = ipairs
      L10_2 = L8_2
      L9_2, L10_2, L11_2 = L9_2(L10_2)
      for L12_2, L13_2 in L9_2, L10_2, L11_2 do
        L13_2.is_dead = true
      end
    end
  else
    L4_2 = A0_2._ctx
    L4_2 = L4_2.model
    L4_2 = L4_2.hero_event_enemies
    L5_2 = 1
    L6_2 = A1_2.teams
    L6_2 = #L6_2
    L7_2 = 1
    for L8_2 = L5_2, L6_2, L7_2 do
      L9_2 = A1_2.id
      L10_2 = "_wave_"
      L11_2 = L8_2
      L9_2 = L9_2 .. L10_2 .. L11_2
      L9_2 = L4_2[L9_2]
      L10_2 = A1_2.teams
      L10_2 = L10_2[L8_2]
      L11_2 = ipairs
      L12_2 = L10_2
      L11_2, L12_2, L13_2 = L11_2(L12_2)
      for L14_2, L15_2 in L11_2, L12_2, L13_2 do
        L16_2 = L15_2.id
        L16_2 = L9_2[L16_2]
        L17_2 = L16_2
        L16_2 = L16_2.dump
        L16_2 = L16_2(L17_2)
        L17_2 = pairs
        L18_2 = L16_2
        L17_2, L18_2, L19_2 = L17_2(L18_2)
        for L20_2, L21_2 in L17_2, L18_2, L19_2 do
          L15_2[L20_2] = L21_2
        end
      end
    end
  end
end

L9_1.load_units_hp_mp = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L5_2 = A2_2
  L4_2 = A2_2.random
  L6_2 = A1_2.skins_min
  if not L6_2 then
    L6_2 = 0
  end
  L7_2 = A1_2.skins_max
  if not L7_2 then
    L7_2 = 0
  end
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = L2_1.skins
  L5_2 = L5_2.by_hero_id
  L6_2 = A0_2.id
  L5_2 = L5_2[L6_2]
  L6_2 = nil
  L7_2 = {}
  L8_2 = ipairs
  L9_2 = L5_2
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = L12_2.is_default
    if L13_2 then
      L6_2 = L12_2
    else
      L13_2 = table
      L13_2 = L13_2.insert
      L14_2 = L7_2
      L15_2 = L12_2
      L13_2(L14_2, L15_2)
    end
  end
  L8_2 = {}
  L9_2 = table
  L9_2 = L9_2.insert
  L10_2 = L8_2
  L11_2 = {}
  L12_2 = L6_2.id
  L11_2.id = L12_2
  L12_2 = L10_1
  L11_2.level = L12_2
  L9_2(L10_2, L11_2)
  L9_2 = 1
  L10_2 = L4_2 - 1
  L11_2 = 1
  for L12_2 = L9_2, L10_2, L11_2 do
    L13_2 = L7_2[1]
    if not L13_2 then
      break
    end
    L14_2 = A2_2
    L13_2 = A2_2.random
    L15_2 = 1
    L16_2 = #L7_2
    L13_2 = L13_2(L14_2, L15_2, L16_2)
    L14_2 = L7_2[L13_2]
    L15_2 = table
    L15_2 = L15_2.remove
    L16_2 = L7_2
    L17_2 = L13_2
    L15_2(L16_2, L17_2)
    L15_2 = table
    L15_2 = L15_2.insert
    L16_2 = L8_2
    L17_2 = {}
    L18_2 = L14_2.id
    L17_2.id = L18_2
    L18_2 = L10_1
    L17_2.level = L18_2
    L15_2(L16_2, L17_2)
    L15_2 = table
    L15_2 = L15_2.insert
    L16_2 = A3_2
    L17_2 = L14_2.icon
    L15_2(L16_2, L17_2)
  end
  L10_2 = A2_2
  L9_2 = A2_2.random_element
  L11_2 = L8_2
  L9_2 = L9_2(L10_2, L11_2)
  A0_2.skins = L8_2
  L10_2 = L9_2.id
  A0_2.active_skin = L10_2
end

L9_1.add_skins_to_hero = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L4_2 = A2_2
  L3_2 = A2_2.random
  L5_2 = A1_2.runes_min
  if not L5_2 then
    L5_2 = 0
  end
  L6_2 = A1_2.runes_max
  if not L6_2 then
    L6_2 = 0
  end
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = L2_1.units
  L4_2 = L4_2.by_id
  L5_2 = A0_2.id
  L4_2 = L4_2[L5_2]
  L4_2 = L4_2.rune_tree_def
  if not L4_2 then
    return
  end
  L5_2 = {}
  L6_2 = ipairs
  L7_2 = L4_2.tree
  L7_2 = L7_2.by_slot_id_sorted
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.unit_rank
    L12_2 = A0_2.rank
    if L11_2 <= L12_2 then
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = L5_2
      L13_2 = L10_2
      L11_2(L12_2, L13_2)
    end
  end
  L6_2 = #L5_2
  if L3_2 > L6_2 then
    L3_2 = #L5_2
  end
  L6_2 = {}
  L7_2 = A1_2.runes_rank
  L8_2 = L2_1.runes_rank_up
  L8_2 = L8_2.by_id
  L8_2 = L8_2[L7_2]
  L8_2 = L8_2.max_level
  L9_2 = 1
  L10_2 = L3_2
  L11_2 = 1
  for L12_2 = L9_2, L10_2, L11_2 do
    L14_2 = A2_2
    L13_2 = A2_2.random
    L15_2 = 1
    L16_2 = #L5_2
    L13_2 = L13_2(L14_2, L15_2, L16_2)
    L14_2 = L5_2[L13_2]
    L15_2 = table
    L15_2 = L15_2.remove
    L16_2 = L5_2
    L17_2 = L13_2
    L15_2(L16_2, L17_2)
    L15_2 = L2_1._runes_by_type_quality
    L16_2 = L14_2.rune_type
    L15_2 = L15_2[L16_2]
    L15_2 = L15_2[L7_2]
    L17_2 = A2_2
    L16_2 = A2_2.random
    L18_2 = 1
    L19_2 = #L15_2
    L16_2 = L16_2(L17_2, L18_2, L19_2)
    L17_2 = L15_2[L16_2]
    L18_2 = L14_2.slot_id
    L19_2 = "_rune_"
    L20_2 = L17_2.id
    L18_2 = L18_2 .. L19_2 .. L20_2
    L6_2[L18_2] = L8_2
  end
  A0_2.runes = L6_2
end

L9_1.add_runes_to_hero = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_model
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2
  L2_2 = L2_2.path_unit_proto
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L9_1.path_unit_proto = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = A0_2._ctx
  L1_2 = L1_2.model
  L1_2 = L1_2.hero_event_squad
  L3_2 = L1_2
  L2_2 = L1_2.get_squad
  L2_2, L3_2 = L2_2(L3_2)
  L4_2 = A0_2._ctx
  L4_2 = L4_2.model
  L4_2 = L4_2.hero_event_mercenary
  L5_2 = L4_2
  L4_2 = L4_2.dump_all
  L4_2 = L4_2(L5_2)
  L5_2 = {}
  L6_2 = ipairs
  L7_2 = L3_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = L5_2
    L13_2 = L10_2
    L11_2(L12_2, L13_2)
  end
  L6_2 = ipairs
  L7_2 = L4_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = L5_2
    L13_2 = L10_2
    L11_2(L12_2, L13_2)
  end
  return L5_2
end

L9_1.get_all_units_in_squad = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._ctx
  L1_2 = L1_2.model
  L1_2 = L1_2.hero_event_squad
  L3_2 = L1_2
  L2_2 = L1_2.get_used_squad
  return L2_2(L3_2)
end

L9_1.get_user_used_squad = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2._ctx
  L1_2 = L1_2.model
  L1_2 = L1_2.hero_event_squad
  L3_2 = L1_2
  L2_2 = L1_2.get_squad
  L2_2, L3_2 = L2_2(L3_2)
  L4_2 = L2_2
  L5_2 = L3_2
  return L4_2, L5_2
end

L9_1.get_user_squad = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._ctx
  L1_2 = L1_2.model
  L1_2 = L1_2.hero_event_squad
  L3_2 = L1_2
  L2_2 = L1_2.get_old_squad
  L2_2 = L2_2(L3_2)
  return L2_2
end

L9_1.get_user_old_squad = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2._ctx
  L1_2 = L1_2.model
  L1_2 = L1_2.hero_event_enemy_map
  L3_2 = L1_2
  L2_2 = L1_2.get_last_point
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.dump
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2.is_completed
  return L4_2
end

L9_1.current_map_is_finished = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = {}
  L2_2 = nil
  L3_2 = A0_2._ctx
  L3_2 = L3_2.model
  L3_2 = L3_2.hero_event_battle_buffs
  L5_2 = L3_2
  L4_2 = L3_2.get_buffs_for_choose
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2[1]
  if L5_2 then
    L2_2 = true
    L1_2 = L4_2
  end
  L5_2 = L1_2
  L6_2 = L2_2
  return L5_2, L6_2
end

L9_1.get_buffs_for_choose = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = {}
  L2_2 = nil
  L3_2 = A0_2._ctx
  L3_2 = L3_2.model
  L3_2 = L3_2.hero_event_battle_tags
  L5_2 = L3_2
  L4_2 = L3_2.get_tags_for_choose
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2[1]
  if L5_2 then
    L2_2 = true
    L1_2 = L4_2
  end
  L5_2 = L1_2
  L6_2 = L2_2
  return L5_2, L6_2
end

L9_1.get_tags_for_choose = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2._ctx
  L1_2 = L1_2.model
  L1_2 = L1_2.hero_event_battle_buffs
  L3_2 = L1_2
  L2_2 = L1_2.get_buffs_for_choose
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2._ctx
  L3_2 = L3_2.model
  L3_2 = L3_2.hero_event_battle_tags
  L5_2 = L3_2
  L4_2 = L3_2.get_tags_for_choose
  L4_2 = L4_2(L5_2)
  L5_2 = L2_2[1]
  if not L5_2 then
    L5_2 = L4_2[1]
    if not L5_2 then
      goto lbl_19
    end
  end
  L5_2 = true
  do return L5_2 end
  ::lbl_19::
end

L9_1.get_wait_battle_buffs_for_choose = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2._ctx
  L1_2 = L1_2.model
  L1_2 = L1_2.hero_event_enemy_map
  L2_2 = L1_2.state
  L2_2 = L2_2.resources_point
  L3_2 = L1_2[L2_2]
  L5_2 = L3_2
  L4_2 = L3_2.is_completed
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L4_2 = L2_2
    L5_2 = true
    return L4_2, L5_2
  end
  L4_2 = nil
  L5_2 = nil
  return L4_2, L5_2
end

L9_1.get_resources_for_choose = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2._mercenary_max_gs
  L2_2 = L2_2[A1_2]
  if L2_2 then
    L2_2 = A0_2._mercenary_max_gs
    L2_2 = L2_2[A1_2]
    return L2_2
  end
  L2_2 = L4_1.get_ideal
  L3_2 = A1_2
  L4_2 = A0_2._ctx
  L4_2 = L4_2.model
  L4_2 = L4_2.user
  L4_2 = L4_2.team
  L4_2 = L4_2.level
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2._ctx
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2 = L3_2(L4_2)
  L2_2.selected_at = L3_2
  L3_2 = L3_1
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2.gs
  L5_2 = A0_2._mercenary_max_gs
  L5_2[A1_2] = L4_2
  return L4_2
end

L9_1.get_mercenary_max_gs = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2._mercenary_gs
  L3_2 = A1_2.id
  L2_2 = L2_2[L3_2]
  if L2_2 then
    L2_2 = A0_2._mercenary_gs
    L3_2 = A1_2.id
    L2_2 = L2_2[L3_2]
    return L2_2
  end
  L2_2 = A0_2._ctx
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  A1_2.selected_at = L2_2
  L2_2 = L3_1
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2.gs
  L4_2 = A0_2._mercenary_gs
  L5_2 = A1_2.id
  L4_2[L5_2] = L3_2
  return L3_2
end

L9_1.get_mercenary_gs = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = L8_1
  L4_2 = L3_2
  L3_2 = L3_2.get
  L5_2 = "get_hero_event_top"
  L6_2 = {}
  L7_2 = A0_2._ctx
  L7_2 = L7_2.user_id
  L6_2.uid = L7_2
  L6_2.season_id = A1_2
  L6_2.league = A2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2, L6_2)
  if L3_2 then
    L5_2 = true
    L6_2 = json
    L6_2 = L6_2.decode
    L7_2 = L3_2
    L6_2, L7_2 = L6_2(L7_2)
    return L5_2, L6_2, L7_2
  else
    L5_2 = nil
    L6_2 = L4_2
    return L5_2, L6_2
  end
end

L9_1.get_season_top = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.action_info
  if not L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.get_action_info
    L3_2 = A0_2._ctx
    L4_2 = L3_2
    L3_2 = L3_2.server_time
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2)
  end
  L2_2 = L1_2.current_season
  if L2_2 then
    L2_2 = A0_2._ctx
    L2_2 = L2_2.instance
    L3_2 = L2_2
    L2_2 = L2_2.set_user_profile_data
    L4_2 = "last_he_season"
    L5_2 = L1_2.current_season
    L5_2 = L5_2.id
    L2_2(L3_2, L4_2, L5_2)
  end
  A0_2._tutorial_showed = true
end

L9_1.save_tutorial_season = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2._tutorial_showed
  if L1_2 then
    L1_2 = false
    return L1_2
  end
  L1_2 = A0_2.action_info
  if not L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.get_action_info
    L3_2 = A0_2._ctx
    L4_2 = L3_2
    L3_2 = L3_2.server_time
    L3_2, L4_2 = L3_2(L4_2)
    L1_2 = L1_2(L2_2, L3_2, L4_2)
  end
  L2_2 = L1_2.current_season
  if L2_2 then
    L2_2 = A0_2._ctx
    L3_2 = L2_2
    L2_2 = L2_2.get_user_profile_data
    L4_2 = "last_he_season"
    L2_2 = L2_2(L3_2, L4_2)
    if not L2_2 then
      L2_2 = 0
    end
    L3_2 = L1_2.current_season
    L3_2 = L3_2.id
    L3_2 = L3_2 ~= L2_2
    return L3_2
  end
end

L9_1.need_show_tutorial = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = nil
  L2_2 = nil
  L4_2 = A0_2
  L3_2 = A0_2.get_model
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2.group_id
  L5_2 = L2_1.hero_event_leagues
  L5_2 = L5_2.by_id
  L5_2 = L5_2[L4_2]
  if L5_2 then
    L1_2 = L5_2.league
    L6_2 = ipairs
    L7_2 = L2_1.hero_event_leagues
    L7_2 = L7_2.by_id_sorted
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L11_2 = L10_2.league
      if L11_2 == L1_2 then
        L11_2 = L2_2 or L11_2
        if not L2_2 then
          L11_2 = 0
        end
        L2_2 = L11_2 + 1
        L11_2 = L10_2.id
        if L11_2 == L4_2 then
          break
        end
      end
    end
  end
  L6_2 = L1_2
  L7_2 = L2_2
  return L6_2, L7_2
end

L9_1.get_league_info = L11_1
return L9_1
