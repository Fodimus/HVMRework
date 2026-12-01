local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1, L34_1, L35_1, L36_1, L37_1, L38_1, L39_1, L40_1, L41_1, L42_1, L43_1, L44_1, L45_1, L46_1, L47_1, L48_1, L49_1, L50_1, L51_1, L52_1, L53_1, L54_1, L55_1, L56_1, L57_1, L58_1, L59_1, L60_1, L61_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.scene_manager"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.scene_base"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.string"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "utils.time"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.message_box"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.constants"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.battle.battle"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.battle.unit"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "model.battle.hero"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "model.battle.guild_boss"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "model.battle.pet"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "model.battle.titan"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "model.battle.titan_unit"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "editor.select_skins"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "editor.select_hero"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "editor.effect_viewer"
L16_1 = L16_1(L17_1)
L17_1 = require
L18_1 = "model.defs"
L17_1 = L17_1(L18_1)
L18_1 = require
L19_1 = "battle.battle"
L18_1 = L18_1(L19_1)
L19_1 = require
L20_1 = "battle.unit"
L19_1 = L19_1(L20_1)
L20_1 = require
L21_1 = "battle.pet_unit"
L20_1 = L20_1(L21_1)
L21_1 = require
L22_1 = "battle.titan_unit"
L21_1 = L21_1(L22_1)
L22_1 = require
L23_1 = "battle.utils"
L22_1 = L22_1(L23_1)
L23_1 = require
L24_1 = "editor.resources_checker"
L23_1 = L23_1(L24_1)
L24_1 = require
L25_1 = "scenes.base_battle_scene"
L24_1 = L24_1(L25_1)
L25_1 = L0_1.class
L26_1 = L8_1
L25_1 = L25_1(L26_1)
L26_1 = L0_1.class
L27_1 = L11_1
L26_1 = L26_1(L27_1)
L27_1 = L0_1.class
L28_1 = L13_1
L27_1 = L27_1(L28_1)
L28_1 = L0_1.class
L29_1 = L9_1
L28_1 = L28_1(L29_1)
L29_1 = L0_1.class
L30_1 = L10_1
L29_1 = L29_1(L30_1)
L30_1 = L0_1.class
L31_1 = L11_1
L30_1 = L30_1(L31_1)
L31_1 = L0_1.class
L32_1 = L12_1
L31_1 = L31_1(L32_1)
L32_1 = L0_1.class
L33_1 = L7_1
L32_1 = L32_1(L33_1)
L33_1 = L0_1.class
L34_1 = L18_1
L33_1 = L33_1(L34_1)
L34_1 = "bg_ch_1_st_3"
L35_1 = false
L36_1 = application
L36_1 = L36_1.profile
L36_1 = L36_1.editor_hero
if not L36_1 then
  L36_1 = 27
end
L37_1 = nil
L38_1 = 0

function L39_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.background
  L2_2 = L1_2
  L1_2 = L1_2.Load
  L3_2 = application
  L3_2 = L3_2.background_file
  L4_2 = "gamedata/art/backgrounds/"
  L5_2 = L34_1
  L4_2 = L4_2 .. L5_2
  L3_2 = L3_2(L4_2)
  L4_2 = application
  L4_2 = L4_2.resources
  L1_2(L2_2, L3_2, L4_2)
end

L33_1.load_background = L39_1
L39_1 = 7000000

function L40_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = assert
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = require
  L3_2 = "client.context"
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2.instance
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2 = L3_2(L4_2)
  A1_2.selected_at = L3_2
  L4_2 = L28_1.baseclass
  L4_2 = L4_2._init
  L5_2 = A0_2
  L6_2 = A1_2
  L4_2(L5_2, L6_2)
  L4_2 = A0_2.manual_skill
  if L4_2 then
    L4_2 = A0_2.manual_skill
    L4_2 = L4_2.def
    L4_2.cost_mp = 0
    L4_2 = A0_2.manual_skill
    L4_2.cd_remaining = 0
  end
end

L28_1._init = L40_1

function L40_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = assert
  L4_2 = A1_2
  L3_2(L4_2)
  L3_2 = require
  L4_2 = "client.context"
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2.instance
  L5_2 = L4_2
  L4_2 = L4_2.server_time
  L4_2 = L4_2(L5_2)
  A1_2.selected_at = L4_2
  L5_2 = L29_1.baseclass
  L5_2 = L5_2._init
  L6_2 = A0_2
  L7_2 = A1_2
  L8_2 = A2_2
  L5_2(L6_2, L7_2, L8_2)
end

L29_1._init = L40_1

function L40_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L35_1
  if L2_2 then
    L2_2 = L25_1.baseclass
    L2_2 = L2_2.process_ai
    L3_2 = A0_2
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  else
    L2_2 = nil
    return L2_2
  end
end

L25_1.process_ai = L40_1

function L40_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L35_1
  if L2_2 then
    L2_2 = L26_1.baseclass
    L2_2 = L2_2.process_ai
    L3_2 = A0_2
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  else
    L2_2 = nil
    return L2_2
  end
end

L26_1.process_ai = L40_1

function L40_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L35_1
  if L2_2 then
    L2_2 = L27_1.baseclass
    L2_2 = L2_2.process_ai
    L3_2 = A0_2
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  else
    L2_2 = nil
    return L2_2
  end
end

L27_1.process_ai = L40_1

function L40_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L35_1
  if L2_2 then
    L2_2 = A0_2.def
    L2_2 = L2_2.id
    L3_2 = L36_1
    if L2_2 == L3_2 then
      L3_2 = A0_2
      L2_2 = A0_2.search_target
      L2_2 = L2_2(L3_2)
      L3_2 = A0_2.buff_effects
      L3_2 = L3_2.building
      if L2_2 then
        if L3_2 then
          L5_2 = A0_2
          L4_2 = A0_2.do_idle
          L4_2(L5_2)
        else
          L5_2 = A0_2
          L4_2 = A0_2.walk_to
          L6_2 = L2_2
          L4_2(L5_2, L6_2)
        end
      end
    else
      L2_2 = L28_1.baseclass
      L2_2 = L2_2.process_ai
      L3_2 = A0_2
      L4_2 = A1_2
      L2_2(L3_2, L4_2)
    end
  else
    L2_2 = nil
    return L2_2
  end
end

L28_1.process_ai = L40_1

function L40_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L28_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._need_move
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.do_walk
    L4_2 = {}
    L5_2 = A0_2.position
    L5_2 = L5_2[1]
    L6_2 = A0_2._need_move
    L6_2 = L6_2 * 10
    L5_2 = L5_2 + L6_2
    L6_2 = A0_2.position
    L6_2 = L6_2[2]
    L4_2[1] = L5_2
    L4_2[2] = L6_2
    L2_2(L3_2, L4_2)
  else
    L2_2 = A0_2._need_idle
    if L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.do_idle
      L2_2(L3_2)
    end
  end
  A0_2._need_move = nil
  A0_2._need_idle = false
end

L28_1.update = L40_1

function L40_1(A0_2)
  local L1_2
  A0_2._need_move = 1
  A0_2._need_idle = false
end

L28_1._move_right = L40_1

function L40_1(A0_2)
  local L1_2
  A0_2._need_move = -1
  A0_2._need_idle = false
end

L28_1._move_left = L40_1

function L40_1(A0_2)
  local L1_2
  A0_2._need_move = nil
  A0_2._need_idle = true
end

L28_1._idle = L40_1

function L40_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.search_target
  L1_2 = L1_2(L2_2)
  L3_2 = A0_2
  L2_2 = A0_2.get_manual_skill_select_type
  L2_2 = L2_2(L3_2)
  L3_2 = L6_1.skill_target_select_type
  L3_2 = L3_2.none
  L2_2 = A0_2.manual_skill
  L3_2 = L2_2
  L2_2 = L2_2.can_cast_with_target
  L4_2 = L1_2
  L2_2 = L2_2 ~= L3_2 and L2_2
  return L2_2
end

L28_1.can_cast_manual_skill = L40_1

function L40_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.search_target
  L2_2 = L2_2(L3_2)
  A0_2.ai_target = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.set_mp
  L4_2 = A0_2.attribs
  L4_2 = L4_2.MP
  L2_2(L3_2, L4_2)
  L2_2 = L28_1.baseclass
  L2_2 = L2_2.cast_manual_skill
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L28_1.cast_manual_skill = L40_1
L40_1 = L28_1.process_ai
L29_1.process_ai = L40_1
L40_1 = L28_1.update
L29_1.update = L40_1
L40_1 = L28_1._move_right
L29_1._move_right = L40_1
L40_1 = L28_1._move_left
L29_1._move_left = L40_1
L40_1 = L28_1.can_cast_manual_skill
L29_1.can_cast_manual_skill = L40_1
L40_1 = L28_1.cast_manual_skill
L29_1.cast_manual_skill = L40_1
L40_1 = L28_1._idle
L29_1._idle = L40_1

function L40_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = assert
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = require
  L3_2 = "client.context"
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2.instance
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2 = L3_2(L4_2)
  A1_2.selected_at = L3_2
  L4_2 = L31_1.baseclass
  L4_2 = L4_2._init
  L5_2 = A0_2
  L6_2 = A1_2
  L4_2(L5_2, L6_2)
  L4_2 = A0_2.manual_skill
  if L4_2 then
    L4_2 = A0_2.manual_skill
    L4_2 = L4_2.def
    L4_2.cost_mp = 0
    L4_2 = A0_2.manual_skill
    L4_2.cd_remaining = 0
  end
end

L31_1._init = L40_1

function L40_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L35_1
  if L2_2 then
    L2_2 = A0_2.def
    L2_2 = L2_2.id
    L3_2 = L36_1
    if L2_2 == L3_2 then
      L3_2 = A0_2
      L2_2 = A0_2.search_target
      L2_2 = L2_2(L3_2)
      L3_2 = A0_2.buff_effects
      L3_2 = L3_2.building
      if L2_2 then
        if L3_2 then
          L5_2 = A0_2
          L4_2 = A0_2.do_idle
          L4_2(L5_2)
        else
          L5_2 = A0_2
          L4_2 = A0_2.walk_to
          L6_2 = L2_2
          L4_2(L5_2, L6_2)
        end
      end
    else
      L2_2 = L31_1.baseclass
      L2_2 = L2_2.process_ai
      L3_2 = A0_2
      L4_2 = A1_2
      L2_2(L3_2, L4_2)
    end
  else
    L2_2 = nil
    return L2_2
  end
end

L31_1.process_ai = L40_1

function L40_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L31_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._need_move
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.do_walk
    L4_2 = {}
    L5_2 = A0_2.position
    L5_2 = L5_2[1]
    L6_2 = A0_2._need_move
    L6_2 = L6_2 * 10
    L5_2 = L5_2 + L6_2
    L6_2 = A0_2.position
    L6_2 = L6_2[2]
    L4_2[1] = L5_2
    L4_2[2] = L6_2
    L2_2(L3_2, L4_2)
  else
    L2_2 = A0_2._need_idle
    if L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.do_idle
      L2_2(L3_2)
    end
  end
  A0_2._need_move = nil
  A0_2._need_idle = false
end

L31_1.update = L40_1

function L40_1(A0_2)
  local L1_2
  A0_2._need_move = 1
  A0_2._need_idle = false
end

L31_1._move_right = L40_1

function L40_1(A0_2)
  local L1_2
  A0_2._need_move = -1
  A0_2._need_idle = false
end

L31_1._move_left = L40_1

function L40_1(A0_2)
  local L1_2
  A0_2._need_move = nil
  A0_2._need_idle = true
end

L31_1._idle = L40_1

function L40_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.search_target
  L1_2 = L1_2(L2_2)
  L3_2 = A0_2
  L2_2 = A0_2.get_manual_skill_select_type
  L2_2 = L2_2(L3_2)
  L3_2 = L6_1.skill_target_select_type
  L3_2 = L3_2.none
  L2_2 = A0_2.manual_skill
  L3_2 = L2_2
  L2_2 = L2_2.can_cast_with_target
  L4_2 = L1_2
  L2_2 = L2_2 ~= L3_2 and L2_2
  return L2_2
end

L31_1.can_cast_manual_skill = L40_1

function L40_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.search_target
  L2_2 = L2_2(L3_2)
  A0_2.ai_target = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.set_mp
  L4_2 = A0_2.attribs
  L4_2 = L4_2.MP
  L2_2(L3_2, L4_2)
  L2_2 = L31_1.baseclass
  L2_2 = L2_2.cast_manual_skill
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L31_1.cast_manual_skill = L40_1

function L40_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = ipairs
  L2_2 = L17_1.guild_boss_configs
  L2_2 = L2_2.by_id_sorted
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2.boss_id
    L7_2 = A0_2.id
    if L6_2 == L7_2 then
      L6_2 = true
      L7_2 = {}
      L8_2 = L5_2.abilities
      L7_2.abilities = L8_2
      return L6_2, L7_2
    end
  end
  L1_2 = false
  return L1_2
end

function L41_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = ipairs
  L2_2 = L17_1.clanwar_boss_configs
  L2_2 = L2_2.by_id_sorted
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2.boss_id
    L7_2 = A0_2.id
    if L6_2 == L7_2 then
      L6_2 = nil
      L7_2 = L17_1.clanwar_map_configs
      L7_2 = L7_2.by_id_sorted
      L7_2 = #L7_2
      L8_2 = 1
      L9_2 = -1
      for L10_2 = L7_2, L8_2, L9_2 do
        L11_2 = L17_1.clanwar_map_configs
        L11_2 = L11_2.by_id
        L11_2 = L11_2[L10_2]
        L12_2 = L11_2.boss_id
        L13_2 = L5_2.id
        if L12_2 == L13_2 then
          L6_2 = L11_2
          break
        end
      end
      L7_2 = true
      L8_2 = {}
      L9_2 = L5_2.abilities
      L8_2.abilities = L9_2
      L9_2 = L6_2 or L9_2
      if not L6_2 then
        L9_2 = {}
      end
      L9_2 = L9_2.immortal
      L8_2.immortal = L9_2
      L9_2 = L6_2 or L9_2
      if not L6_2 then
        L9_2 = {}
      end
      L9_2 = L9_2.is_titan
      L8_2.is_titan = L9_2
      return L7_2, L8_2
    end
  end
  L1_2 = false
  return L1_2
end

function L42_1(A0_2)
  local L1_2
  A0_2._need_move = 1
  A0_2._need_idle = false
end

L30_1._move_right = L42_1

function L42_1(A0_2)
  local L1_2
  A0_2._need_move = -1
  A0_2._need_idle = false
end

L30_1._move_left = L42_1

function L42_1(A0_2)
  local L1_2
  A0_2._need_move = nil
  A0_2._need_idle = true
end

L30_1._idle = L42_1

function L42_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L30_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._need_move
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.do_walk
    L4_2 = {}
    L5_2 = A0_2.position
    L5_2 = L5_2[1]
    L6_2 = A0_2._need_move
    L6_2 = L6_2 * 10
    L5_2 = L5_2 + L6_2
    L6_2 = A0_2.position
    L6_2 = L6_2[2]
    L4_2[1] = L5_2
    L4_2[2] = L6_2
    L2_2(L3_2, L4_2)
  else
    L2_2 = A0_2._need_idle
    if L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.do_idle
      L2_2(L3_2)
    end
  end
  A0_2._need_move = nil
  A0_2._need_idle = false
end

L30_1.update = L42_1

function L42_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = L35_1
  if L3_2 then
    L3_2 = L30_1.baseclass
    L3_2 = L3_2.process_move
    L4_2 = A0_2
    L5_2 = A1_2
    L6_2 = A2_2
    L3_2(L4_2, L5_2, L6_2)
  else
    L4_2 = A0_2
    L3_2 = A0_2.update_velocity
    L3_2(L4_2)
    L3_2 = A0_2.position
    L4_2 = A0_2.destination
    L5_2 = L3_2[1]
    L6_2 = A0_2.velocity
    L6_2 = L6_2[1]
    L6_2 = L6_2 * A2_2
    L5_2 = L5_2 + L6_2
    L3_2[1] = L5_2
    L5_2 = L3_2[2]
    L6_2 = A0_2.velocity
    L6_2 = L6_2[2]
    L6_2 = L6_2 * A2_2
    L5_2 = L5_2 + L6_2
    L3_2[2] = L5_2
    L5_2 = A0_2.battle
    L5_2 = L5_2.stage_rect
    L5_2 = L5_2.maxX
    L5_2 = L5_2 - 30
    L6_2 = A0_2.battle
    L6_2 = L6_2.stage_rect
    L6_2 = L6_2.minX
    L6_2 = L6_2 + 30
    L7_2 = A0_2.velocity
    L7_2 = L7_2[1]
    if 0 < L7_2 then
      L7_2 = L3_2[1]
      if L5_2 < L7_2 then
        L3_2[1] = L5_2
    end
    else
      L7_2 = A0_2.velocity
      L7_2 = L7_2[1]
      if L7_2 < 0 then
        L7_2 = L3_2[1]
        if L6_2 > L7_2 then
          L3_2[1] = L6_2
        end
      end
    end
    L7_2 = A0_2.prev_position
    L8_2 = L3_2[1]
    L7_2[1] = L8_2
    L7_2 = A0_2.prev_position
    L8_2 = L3_2[2]
    L7_2[2] = L8_2
  end
end

L30_1.process_move = L42_1

function L42_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L35_1
  if L2_2 then
    L2_2 = L30_1.baseclass
    L2_2 = L2_2.process_ai
    L3_2 = A0_2
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  else
    L2_2 = nil
    return L2_2
  end
end

L30_1.process_ai = L42_1

function L42_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = assert
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.type
  L3_2 = L6_1.unit_type
  L3_2 = L3_2.pet
  if L2_2 == L3_2 then
    L2_2 = L30_1
    L3_2 = A1_2
    return L2_2(L3_2)
  else
    L2_2 = A1_2.type
    L3_2 = L6_1.unit_type
    L3_2 = L3_2.titan
    if L2_2 == L3_2 then
      L2_2 = L31_1
      L3_2 = A1_2
      return L2_2(L3_2)
    else
      L2_2 = L40_1
      L3_2 = A1_2
      L2_2, L3_2 = L2_2(L3_2)
      if L2_2 then
        L4_2 = L29_1
        L5_2 = A1_2
        L6_2 = {}
        L7_2 = L3_2.abilities
        L6_2.abilities = L7_2
        return L4_2(L5_2, L6_2)
      else
        L4_2 = L41_1
        L5_2 = A1_2
        L4_2, L5_2 = L4_2(L5_2)
        L3_2 = L5_2
        L2_2 = L4_2
        if L2_2 then
          L4_2 = L29_1
          L5_2 = A1_2
          L6_2 = {}
          L7_2 = L3_2.abilities
          L6_2.abilities = L7_2
          return L4_2(L5_2, L6_2)
        else
          L4_2 = L28_1
          L5_2 = A1_2
          return L4_2(L5_2)
        end
      end
    end
  end
end

L32_1.create_left_unit = L42_1

function L42_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = {}
  L2_2 = 320
  L3_2 = -140
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  return L1_2
end

L32_1.get_pet_initial_positions = L42_1
L42_1 = nil
L43_1 = nil
L44_1 = true
L45_1 = false
L46_1 = {}
L47_1 = 1
L48_1 = 42
L49_1 = 6
L50_1 = 51
L51_1 = 11
L46_1[1] = L47_1
L46_1[2] = L48_1
L46_1[3] = L49_1
L46_1[4] = L50_1
L46_1[5] = L51_1
L47_1 = {}
L48_1 = 6009
L49_1 = 6003
L50_1 = 6007
L51_1 = 6008
L52_1 = 6004
L47_1[1] = L48_1
L47_1[2] = L49_1
L47_1[3] = L50_1
L47_1[4] = L51_1
L47_1[5] = L52_1

function L48_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = 3
  L3_2 = L35_1
  if L3_2 then
    L2_2 = 5
  end
  L3_2 = 1
  L4_2 = L2_2
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = {}
    L7_2.is_monster = true
    L7_2.is_boss = false
    L7_2.hp_mod = 50
    L7_2.dps_mod = 1
    L7_2.size_mod = 1
    L7_2.money = 100
    L7_2.estimate_rank = true
    L7_2.estimate_skill = true
    L8_2 = {}
    if A1_2 then
      L9_2 = L47_1[L6_2]
      if L9_2 then
        goto lbl_26
      end
    end
    L9_2 = L46_1[L6_2]
    ::lbl_26::
    L8_2.id = L9_2
    L8_2.level = 40
    L8_2.stars = 3
    L9_2 = L17_1
    L10_2 = L9_2
    L9_2 = L9_2.find_default_skin
    L11_2 = L8_2.id
    L12_2 = nil
    L9_2 = L9_2(L10_2, L11_2, L12_2)
    if L9_2 then
      L10_2 = L9_2.id
      L8_2.active_skin = L10_2
    end
    L10_2 = nil
    L11_2 = L17_1.units
    L11_2 = L11_2.by_id
    L12_2 = L8_2.id
    L11_2 = L11_2[L12_2]
    L12_2 = L11_2.unit_type
    L13_2 = L6_1.unit_type
    L13_2 = L13_2.pet
    if L12_2 == L13_2 then
      L12_2 = L26_1
      L13_2 = L8_2
      L14_2 = L7_2
      L15_2 = nil
      L12_2 = L12_2(L13_2, L14_2, L15_2)
      L10_2 = L12_2
    else
      L12_2 = L11_2.unit_type
      L13_2 = L6_1.unit_type
      L13_2 = L13_2.titan
      if L12_2 == L13_2 then
        L7_2.estimate_rank = false
        L8_2.rank = 6
        L8_2.level = 20
        L12_2 = L11_2.unit_type
        L8_2.type = L12_2
        L12_2 = L27_1
        L13_2 = L8_2
        L14_2 = L7_2
        L15_2 = nil
        L12_2 = L12_2(L13_2, L14_2, L15_2)
        L10_2 = L12_2
      else
        L12_2 = L25_1
        L13_2 = L8_2
        L14_2 = L7_2
        L15_2 = nil
        L12_2 = L12_2(L13_2, L14_2, L15_2)
        L10_2 = L12_2
      end
    end
    L13_2 = L10_2
    L12_2 = L10_2.set_camp
    L14_2 = L6_1.camp
    L14_2 = L14_2.right
    L12_2(L13_2, L14_2)
    L12_2 = mp
    if not L12_2 then
      L12_2 = 0
    end
    L10_2.mp = L12_2
    L10_2.id = L6_2
    L13_2 = A0_2
    L12_2 = A0_2.add_unit
    L14_2 = L10_2
    L12_2(L13_2, L14_2)
    L12_2 = {}
    L13_2 = A0_2.stage_rect
    L13_2 = L13_2.maxX
    L14_2 = A0_2.initial_positions
    L14_2 = L14_2[L6_2]
    L14_2 = L14_2[1]
    L13_2 = L13_2 - L14_2
    L14_2 = A0_2.initial_positions
    L14_2 = L14_2[L6_2]
    L14_2 = L14_2[2]
    L12_2[1] = L13_2
    L12_2[2] = L14_2
    L10_2.position = L12_2
    L12_2 = L35_1
    if not L12_2 then
      L12_2 = L10_2.attack_range
      L12_2 = L12_2 * 2
      L10_2.attack_range = L12_2
    end
  end
end

L32_1.init_monsters = L48_1

function L48_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.alive_camps
  L2_2 = A0_2.player_camp
  L1_2 = L1_2[L2_2]
  L3_2 = A0_2
  L2_2 = A0_2.get_pets_list
  L4_2 = A0_2.player_camp
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = math
  L3_2 = L3_2.max
  L4_2 = #L1_2
  L5_2 = #L2_2
  return L3_2(L4_2, L5_2)
end

L32_1.get_player_alive_count = L48_1

function L48_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L1_2 = A0_2.foreach_alive_unit
  L3_2 = L6_1.camp
  L3_2 = L3_2.left
  L1_2, L2_2, L3_2 = L1_2(L2_2, L3_2)
  for L4_2 in L1_2, L2_2, L3_2 do
    L6_2 = L4_2
    L5_2 = L4_2._move_left
    L5_2(L6_2)
  end
  L2_2 = A0_2
  L1_2 = A0_2.get_pets_list
  L3_2 = L6_1.camp
  L3_2 = L3_2.left
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = ipairs
  L3_2 = L1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L6_2
    L7_2 = L6_2._move_left
    L7_2(L8_2)
  end
end

L32_1.hero_move_left = L48_1

function L48_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L1_2 = A0_2.foreach_alive_unit
  L3_2 = L6_1.camp
  L3_2 = L3_2.left
  L1_2, L2_2, L3_2 = L1_2(L2_2, L3_2)
  for L4_2 in L1_2, L2_2, L3_2 do
    L6_2 = L4_2
    L5_2 = L4_2._idle
    L5_2(L6_2)
  end
  L2_2 = A0_2
  L1_2 = A0_2.get_pets_list
  L3_2 = L6_1.camp
  L3_2 = L3_2.left
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = ipairs
  L3_2 = L1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L6_2
    L7_2 = L6_2._idle
    L7_2(L8_2)
  end
end

L32_1.hero_idle = L48_1

function L48_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L1_2 = A0_2.foreach_alive_unit
  L3_2 = L6_1.camp
  L3_2 = L3_2.left
  L1_2, L2_2, L3_2 = L1_2(L2_2, L3_2)
  for L4_2 in L1_2, L2_2, L3_2 do
    L6_2 = L4_2
    L5_2 = L4_2.hurt
    L5_2(L6_2)
  end
end

L32_1.hero_hurt = L48_1

function L48_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = {}
  L4_2 = A0_2
  L3_2 = A0_2.get_pets_list
  L5_2 = L6_1.camp
  L5_2 = L5_2.left
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.foreach_alive_unit
  L6_2 = L6_1.camp
  L6_2 = L6_2.left
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
  for L7_2 in L4_2, L5_2, L6_2 do
    L8_2 = #L2_2
    L8_2 = L8_2 + 1
    L2_2[L8_2] = L7_2
  end
  L4_2 = ipairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = #L2_2
    L9_2 = L9_2 + 1
    L2_2[L9_2] = L8_2
  end
  L4_2 = ipairs
  L5_2 = L2_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L10_2 = L8_2
    L9_2 = L8_2.change_state
    L11_2 = L6_1.unit_state
    L11_2 = L11_2.dying
    L9_2(L10_2, L11_2)
    L9_2 = L8_2.delegate
    L10_2 = L9_2
    L9_2 = L9_2.start_animation
    L11_2 = "Death"
    L12_2 = false
    L9_2(L10_2, L11_2, L12_2)
    L9_2 = L17_1
    L10_2 = L9_2
    L9_2 = L9_2.get_unit_icon
    L11_2 = L36_1
    L12_2 = nil
    L9_2 = L9_2(L10_2, L11_2, L12_2)
    L10_2 = L17_1
    L11_2 = L10_2
    L10_2 = L10_2.get_animations_info
    L12_2 = L9_2
    L10_2 = L10_2(L11_2, L12_2)
    L10_2 = L10_2.anim
    L10_2 = L10_2.Death
    L10_2 = L10_2.duration
    if not A1_2 then
      L11_2 = L8_2.delegate
      L12_2 = L11_2
      L11_2 = L11_2.start_with_delay
      L13_2 = L10_2 + 0.5
      
      function L14_2()
        local L0_3, L1_3, L2_3, L3_3, L4_3
        L0_3 = L0_1.new
        L1_3 = {}
        L2_3 = Sandbox
        L2_3 = L2_3.ControllerAlpha
        L3_3 = L8_2.delegate
        L3_3 = L3_3.root
        L4_3 = L3_3
        L3_3 = L3_3.GetColorModificator
        L3_3, L4_3 = L3_3(L4_3)
        L2_3 = L2_3(L3_3, L4_3)
        L1_3.Begin = 1
        L1_3.End = 0
        L1_3[1] = L2_3
        L0_3 = L0_3(L1_3)
        L1_3 = L0_1.new
        L2_3 = {}
        L3_3 = Sandbox
        L3_3 = L3_3.Processor
        L3_3 = L3_3()
        L2_3.Time = 0.5
        L2_3.Controller = L0_3
        L2_3[1] = L3_3
        L1_3 = L1_3(L2_3)
        L3_3 = L1_3
        L2_3 = L1_3.Start
        L2_3(L3_3)
        L2_3 = L8_2.delegate
        L2_3 = L2_3.thread
        L3_3 = L2_3
        L2_3 = L2_3.AddThread
        L4_3 = L1_3
        L2_3(L3_3, L4_3)
      end
      
      L11_2(L12_2, L13_2, L14_2)
    end
    L11_2 = L8_2.delegate
    L12_2 = L11_2
    L11_2 = L11_2.start_with_delay
    L13_2 = L10_2 + 1.5
    
    function L14_2()
      local L0_3, L1_3, L2_3, L3_3
      L0_3 = L8_2.delegate
      L0_3 = L0_3.root
      L1_3 = L0_3
      L0_3 = L0_3.GetColorModificator
      L0_3 = L0_3(L1_3)
      L0_3.Alpha = 1
      L0_3 = L8_2
      L1_3 = L0_3
      L0_3 = L0_3.change_state
      L2_3 = L6_1.unit_state
      L2_3 = L2_3.idle
      L0_3(L1_3, L2_3)
      L0_3 = L8_2.delegate
      L1_3 = L0_3
      L0_3 = L0_3.start_animation
      L2_3 = "Idle"
      L3_3 = true
      L0_3(L1_3, L2_3, L3_3)
    end
    
    L11_2(L12_2, L13_2, L14_2)
  end
end

L32_1.hero_die = L48_1

function L48_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L1_2 = A0_2.foreach_alive_unit
  L3_2 = L6_1.camp
  L3_2 = L3_2.left
  L1_2, L2_2, L3_2 = L1_2(L2_2, L3_2)
  for L4_2 in L1_2, L2_2, L3_2 do
    L5_2 = L4_2.delegate
    L6_2 = L5_2
    L5_2 = L5_2.start_animation
    L7_2 = "Cheer"
    L8_2 = true
    L5_2(L6_2, L7_2, L8_2)
  end
end

L32_1.hero_win = L48_1

function L48_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L1_2 = A0_2.foreach_alive_unit
  L3_2 = L6_1.camp
  L3_2 = L3_2.left
  L1_2, L2_2, L3_2 = L1_2(L2_2, L3_2)
  for L4_2 in L1_2, L2_2, L3_2 do
    L6_2 = L4_2
    L5_2 = L4_2.cast_manual_skill
    L5_2(L6_2)
    break
  end
end

L32_1.hero_ult = L48_1

function L48_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2
  L1_2 = A0_2.foreach_alive_unit
  L3_2 = L6_1.camp
  L3_2 = L3_2.left
  L1_2, L2_2, L3_2 = L1_2(L2_2, L3_2)
  for L4_2 in L1_2, L2_2, L3_2 do
    L5_2 = L4_2.delegate
    L6_2 = L5_2
    L5_2 = L5_2.start_animation
    L7_2 = "Birth"
    L8_2 = false
    L5_2(L6_2, L7_2, L8_2)
    L5_2 = L4_2.delegate
    L6_2 = L5_2
    L5_2 = L5_2.add_animation
    L7_2 = "Idle"
    L8_2 = true
    L5_2(L6_2, L7_2, L8_2)
  end
  L2_2 = A0_2
  L1_2 = A0_2.get_pets_list
  L3_2 = L6_1.camp
  L3_2 = L3_2.left
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = ipairs
  L3_2 = L1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.delegate
    L8_2 = L7_2
    L7_2 = L7_2.start_animation
    L9_2 = "Birth"
    L10_2 = false
    L7_2(L8_2, L9_2, L10_2)
    L7_2 = L6_2.delegate
    L8_2 = L7_2
    L7_2 = L7_2.add_animation
    L9_2 = "Idle"
    L10_2 = true
    L7_2(L8_2, L9_2, L10_2)
  end
end

L32_1.hero_birth = L48_1

function L48_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2
  L1_2 = A0_2.foreach_alive_unit
  L3_2 = L6_1.camp
  L3_2 = L3_2.left
  L1_2, L2_2, L3_2 = L1_2(L2_2, L3_2)
  for L4_2 in L1_2, L2_2, L3_2 do
    L6_2 = L4_2
    L5_2 = L4_2.change_state
    L7_2 = L6_1.unit_state
    L7_2 = L7_2.move
    L5_2(L6_2, L7_2)
    L4_2.action_name = "Move"
    L5_2 = L4_2.delegate
    L6_2 = L5_2
    L5_2 = L5_2.start_animation
    L7_2 = "Move"
    L8_2 = true
    L5_2(L6_2, L7_2, L8_2)
  end
  L2_2 = A0_2
  L1_2 = A0_2.get_pets_list
  L3_2 = L6_1.camp
  L3_2 = L3_2.left
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = ipairs
  L3_2 = L1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L6_2
    L7_2 = L6_2.change_state
    L9_2 = L6_1.unit_state
    L9_2 = L9_2.move
    L7_2(L8_2, L9_2)
    L6_2.action_name = "Move"
    L7_2 = L6_2.delegate
    L8_2 = L7_2
    L7_2 = L7_2.start_animation
    L9_2 = "Move"
    L10_2 = true
    L7_2(L8_2, L9_2, L10_2)
  end
end

L32_1.hero_run_on_place = L48_1

function L48_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L1_2 = A0_2.foreach_alive_unit
  L3_2 = L6_1.camp
  L3_2 = L3_2.left
  L1_2, L2_2, L3_2 = L1_2(L2_2, L3_2)
  for L4_2 in L1_2, L2_2, L3_2 do
    L6_2 = L4_2
    L5_2 = L4_2._move_right
    L5_2(L6_2)
  end
  L2_2 = A0_2
  L1_2 = A0_2.get_pets_list
  L3_2 = L6_1.camp
  L3_2 = L3_2.left
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = ipairs
  L3_2 = L1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L6_2
    L7_2 = L6_2._move_right
    L7_2(L8_2)
  end
end

L32_1.hero_move_right = L48_1

function L48_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2
  L1_2 = A0_2.foreach_alive_unit
  L3_2 = L6_1.camp
  L3_2 = L3_2.right
  L1_2, L2_2, L3_2 = L1_2(L2_2, L3_2)
  for L4_2 in L1_2, L2_2, L3_2 do
    L6_2 = L4_2
    L5_2 = L4_2.do_walk
    L7_2 = {}
    L8_2 = L4_2.position
    L8_2 = L8_2[1]
    L8_2 = L8_2 - 10
    L9_2 = L4_2.position
    L9_2 = L9_2[2]
    L7_2[1] = L8_2
    L7_2[2] = L9_2
    L5_2(L6_2, L7_2)
  end
end

L32_1.monsters_move_left = L48_1

function L48_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L1_2 = A0_2.foreach_alive_unit
  L3_2 = L6_1.camp
  L3_2 = L3_2.right
  L1_2, L2_2, L3_2 = L1_2(L2_2, L3_2)
  for L4_2 in L1_2, L2_2, L3_2 do
    L6_2 = L4_2
    L5_2 = L4_2.do_idle
    L5_2(L6_2)
  end
end

L32_1.monsters_idle = L48_1

function L48_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2
  L1_2 = A0_2.foreach_alive_unit
  L3_2 = L6_1.camp
  L3_2 = L3_2.right
  L1_2, L2_2, L3_2 = L1_2(L2_2, L3_2)
  for L4_2 in L1_2, L2_2, L3_2 do
    L6_2 = L4_2
    L5_2 = L4_2.do_walk
    L7_2 = {}
    L8_2 = L4_2.position
    L8_2 = L8_2[1]
    L8_2 = L8_2 + 10
    L9_2 = L4_2.position
    L9_2 = L9_2[2]
    L7_2[1] = L8_2
    L7_2[2] = L9_2
    L5_2(L6_2, L7_2)
  end
end

L32_1.monsters_move_right = L48_1

function L48_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = {}
  L4_2 = A0_2
  L3_2 = A0_2.get_pets_list
  L5_2 = L6_1.camp
  L5_2 = L5_2.left
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.foreach_alive_unit
  L6_2 = L6_1.camp
  L6_2 = L6_2.left
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
  for L7_2 in L4_2, L5_2, L6_2 do
    L8_2 = #L2_2
    L8_2 = L8_2 + 1
    L2_2[L8_2] = L7_2
  end
  L4_2 = ipairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = #L2_2
    L9_2 = L9_2 + 1
    L2_2[L9_2] = L8_2
  end
  L4_2 = ipairs
  L5_2 = L2_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = true
    L10_2 = L35_1
    if L10_2 then
      L10_2 = L8_2.def
      L10_2 = L10_2.id
      L11_2 = L36_1
      if L10_2 ~= L11_2 then
        L9_2 = false
      end
    end
    if L9_2 then
      L11_2 = L8_2
      L10_2 = L8_2.search_target
      L10_2 = L10_2(L11_2)
      L11_2 = L8_2.skill_list
      L11_2 = L11_2[A1_2]
      if L11_2 then
        L13_2 = L8_2
        L12_2 = L8_2.cast_skill
        L14_2 = L11_2
        L15_2 = L10_2
        L12_2(L13_2, L14_2, L15_2)
      end
    end
  end
end

L32_1.hero_skill = L48_1

function L48_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L2_2 = A0_2.foreach_alive_unit
  L4_2 = L6_1.camp
  L4_2 = L4_2.left
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
  for L5_2 in L2_2, L3_2, L4_2 do
    L6_2 = L5_2.def
    L6_2 = L6_2.id
    if L6_2 == A1_2 then
      L6_2 = L5_2.config
      L6_2 = L6_2.is_summoned
      if not L6_2 then
        return L5_2
      end
    end
  end
end

L32_1.get_specific_hero = L48_1

function L48_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2
  L2_2 = A0_2.foreach_alive_unit
  L4_2 = L6_1.camp
  L4_2 = L4_2.right
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
  for L5_2 in L2_2, L3_2, L4_2 do
    L6_2 = L5_2.id
    if L6_2 == A1_2 then
      L6_2 = A0_2.alive_camps
      L7_2 = L6_1.camp
      L7_2 = L7_2.left
      L6_2 = L6_2[L7_2]
      L6_2 = L6_2[1]
      L7_2 = L5_2.skill_list
      L7_2 = L7_2[1]
      L9_2 = L5_2
      L8_2 = L5_2.cast_skill
      L10_2 = L7_2
      L11_2 = L6_2
      L8_2(L9_2, L10_2, L11_2)
    end
  end
end

L32_1.monsters_ult = L48_1

function L48_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2
  L2_2 = A0_2.foreach_alive_unit
  L4_2 = L6_1.camp
  L4_2 = L4_2.right
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
  for L5_2 in L2_2, L3_2, L4_2 do
    L6_2 = L5_2.id
    if L6_2 == A1_2 then
      L6_2 = A0_2.alive_camps
      L7_2 = L6_1.camp
      L7_2 = L7_2.left
      L6_2 = L6_2[L7_2]
      L6_2 = L6_2[1]
      L7_2 = L5_2.def
      L7_2 = L7_2.basic_skill_id
      if not L7_2 then
        L7_2 = 0
      end
      L8_2 = L5_2.skills
      L8_2 = L8_2[L7_2]
      if L8_2 then
        L10_2 = L5_2
        L9_2 = L5_2.cast_skill
        L11_2 = L8_2
        L12_2 = L6_2
        L9_2(L10_2, L11_2, L12_2)
      end
      break
    end
  end
end

L32_1.monsters_atk = L48_1
L48_1 = L0_1.class
L49_1 = L19_1
L48_1 = L48_1(L49_1)
L49_1 = L0_1.class
L50_1 = L20_1
L49_1 = L49_1(L50_1)
L50_1 = L0_1.class
L51_1 = L21_1
L50_1 = L50_1(L51_1)

function L51_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = L48_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = L0_1.new
  L4_2 = {}
  L5_2 = Sandbox
  L5_2 = L5_2.ColorizedLabel
  L5_2 = L5_2()
  L6_2 = {}
  L7_2 = 0
  L8_2 = 30
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L4_2.Pos = L6_2
  L6_2 = Sandbox
  L6_2 = L6_2.FontAlign
  L6_2 = L6_2.ALIGN_CENTER
  L4_2.Align = L6_2
  L6_2 = fonts
  L6_2 = L6_2.ng_main_10_ol
  L4_2.Font = L6_2
  L4_2.Color = "#222222"
  L4_2[1] = L5_2
  L3_2 = L3_2(L4_2)
  A0_2.info_label_bg = L3_2
  L3_2 = L0_1.new
  L4_2 = {}
  L5_2 = Sandbox
  L5_2 = L5_2.ColorizedLabel
  L5_2 = L5_2()
  L6_2 = {}
  L7_2 = 0
  L8_2 = 30
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L4_2.Pos = L6_2
  L6_2 = Sandbox
  L6_2 = L6_2.FontAlign
  L6_2 = L6_2.ALIGN_CENTER
  L4_2.Align = L6_2
  L6_2 = fonts
  L6_2 = L6_2.ng_main_10_ns
  L4_2.Font = L6_2
  L4_2.Color = "#ffffff"
  L4_2[1] = L5_2
  L3_2 = L3_2(L4_2)
  A0_2.info_label = L3_2
  L3_2 = L0_1.new
  L4_2 = {}
  L5_2 = Sandbox
  L5_2 = L5_2.ColorizedLabel
  L5_2 = L5_2()
  L6_2 = {}
  L7_2 = 0
  L8_2 = 46
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L4_2.Pos = L6_2
  L6_2 = Sandbox
  L6_2 = L6_2.FontAlign
  L6_2 = L6_2.ALIGN_CENTER
  L4_2.Align = L6_2
  L6_2 = fonts
  L6_2 = L6_2.ng_main_10_ol
  L4_2.Font = L6_2
  L4_2.Color = "#222222"
  L4_2[1] = L5_2
  L3_2 = L3_2(L4_2)
  A0_2.effect_label_bg = L3_2
  L3_2 = L0_1.new
  L4_2 = {}
  L5_2 = Sandbox
  L5_2 = L5_2.ColorizedLabel
  L5_2 = L5_2()
  L6_2 = {}
  L7_2 = 0
  L8_2 = 46
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L4_2.Pos = L6_2
  L6_2 = Sandbox
  L6_2 = L6_2.FontAlign
  L6_2 = L6_2.ALIGN_CENTER
  L4_2.Align = L6_2
  L6_2 = fonts
  L6_2 = L6_2.ng_main_10_ns
  L4_2.Font = L6_2
  L4_2.Color = "#ff5555"
  L4_2[1] = L5_2
  L3_2 = L3_2(L4_2)
  A0_2.effect_label = L3_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.AddObject
  L5_2 = A0_2.info_label_bg
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.AddObject
  L5_2 = A0_2.info_label
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.AddObject
  L5_2 = A0_2.effect_label_bg
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.AddObject
  L5_2 = A0_2.effect_label
  L3_2(L4_2, L5_2)
  A0_2.effect_name = "none"
end

L48_1._init = L51_1

function L51_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L48_1.baseclass
  L3_2 = L3_2.start_animation
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A0_2.info_label_bg
  L3_2.Text = A1_2
  L3_2 = A0_2.info_label
  L3_2.Text = A1_2
  A0_2.info_clear_time = 0.1
  A0_2.effect_name = A1_2
end

L48_1.start_animation = L51_1

function L51_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L48_1.baseclass
  L2_2 = L2_2.play_effect
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A1_2.name
  if L3_2 ~= "empty" then
    L3_2 = A0_2.effect_label_bg
    L4_2 = A1_2.name
    L3_2.Text = L4_2
    L3_2 = A0_2.effect_label
    L4_2 = A1_2.name
    L3_2.Text = L4_2
    A0_2.effect_clear_time = 0.1
    L3_2 = A1_2.name
    A0_2.effect_name = L3_2
  end
  return L2_2
end

L48_1.play_effect = L51_1

function L51_1(A0_2, A1_2, ...)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L48_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = ...
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = A0_2.effect_clear_time
  if L2_2 then
    L2_2 = A0_2.effect_clear_time
    L2_2 = L2_2 - A1_2
    A0_2.effect_clear_time = L2_2
    L2_2 = A0_2.effect_clear_time
    if L2_2 < 0 then
      A0_2.effect_clear_time = nil
      L2_2 = A0_2.effect_label
      L2_2.Text = ""
      L2_2 = A0_2.effect_label_bg
      L2_2.Text = ""
    end
  end
  L2_2 = A0_2.info_clear_time
  if L2_2 then
    L2_2 = A0_2.info_clear_time
    L2_2 = L2_2 - A1_2
    A0_2.info_clear_time = L2_2
    L2_2 = A0_2.info_clear_time
    if L2_2 < 0 then
      A0_2.info_clear_time = nil
      L2_2 = A0_2.info_label
      L2_2.Text = ""
    end
  end
end

L48_1.update = L51_1

function L51_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.proto
  L2_2 = L2_2.type
  L3_2 = L6_1.unit_type
  L3_2 = L3_2.pet
  if L2_2 == L3_2 then
    L2_2 = L49_1
    L3_2 = A1_2
    L4_2 = A0_2.inverted
    return L2_2(L3_2, L4_2)
  else
    L2_2 = A1_2.proto
    L2_2 = L2_2.type
    L3_2 = L6_1.unit_type
    L3_2 = L3_2.titan
    if L2_2 == L3_2 then
      L2_2 = L50_1
      L3_2 = A1_2
      L4_2 = A0_2.inverted
      return L2_2(L3_2, L4_2)
    else
      L2_2 = L48_1
      L3_2 = A1_2
      L4_2 = A0_2.inverted
      return L2_2(L3_2, L4_2)
    end
  end
end

L33_1.create_unit_object = L51_1

function L51_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = L33_1.baseclass
  L2_2 = L2_2.add_effect
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L22_1
  L4_2 = L3_2
  L3_2 = L3_2.transform_world
  L5_2 = Sandbox
  L5_2 = L5_2.Vector2f
  L6_2 = A1_2.origin
  L6_2 = L6_2[1]
  L7_2 = A1_2.origin
  L7_2 = L7_2[2]
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A1_2.height
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = L0_1.new
  L5_2 = {}
  L6_2 = Sandbox
  L6_2 = L6_2.ColorizedLabel
  L6_2 = L6_2()
  L7_2 = Sandbox
  L7_2 = L7_2.FontAlign
  L7_2 = L7_2.ALIGN_CENTER
  L5_2.Align = L7_2
  L7_2 = Sandbox
  L7_2 = L7_2.Vector2f
  L8_2 = 0
  L9_2 = 35
  L7_2 = L7_2(L8_2, L9_2)
  L7_2 = L3_2 + L7_2
  L5_2.Pos = L7_2
  L7_2 = A1_2.effect
  L5_2.Text = L7_2
  L7_2 = fonts
  L7_2 = L7_2.ng_main_10_ol
  L5_2.Font = L7_2
  L5_2.Color = "#222222"
  L5_2[1] = L6_2
  L4_2 = L4_2(L5_2)
  L5_2 = L0_1.new
  L6_2 = {}
  L7_2 = Sandbox
  L7_2 = L7_2.ColorizedLabel
  L7_2 = L7_2()
  L8_2 = Sandbox
  L8_2 = L8_2.FontAlign
  L8_2 = L8_2.ALIGN_CENTER
  L6_2.Align = L8_2
  L8_2 = Sandbox
  L8_2 = L8_2.Vector2f
  L9_2 = 0
  L10_2 = 35
  L8_2 = L8_2(L9_2, L10_2)
  L8_2 = L3_2 + L8_2
  L6_2.Pos = L8_2
  L8_2 = A1_2.effect
  L6_2.Text = L8_2
  L8_2 = fonts
  L8_2 = L8_2.ng_main_10_ns
  L6_2.Font = L8_2
  L6_2.Color = "#ffff55"
  L6_2[1] = L7_2
  L5_2 = L5_2(L6_2)
  L6_2 = A0_2.scene
  L7_2 = L6_2
  L6_2 = L6_2.AddObject
  L8_2 = L4_2
  L6_2(L7_2, L8_2)
  L6_2 = A0_2.scene
  L7_2 = L6_2
  L6_2 = L6_2.AddObject
  L8_2 = L5_2
  L6_2(L7_2, L8_2)
  L6_2 = application
  L6_2 = L6_2.thread
  L7_2 = L6_2
  L6_2 = L6_2.AddThread
  
  function L8_2()
    local L0_3, L1_3
    L0_3 = L0_1.pause
    L1_3 = 0.1
    L0_3(L1_3)
    L0_3 = L4_2
    L1_3 = L0_3
    L0_3 = L0_3.RemoveFromScene
    L0_3(L1_3)
    L0_3 = L5_2
    L1_3 = L0_3
    L0_3 = L0_3.RemoveFromScene
    L0_3(L1_3)
  end
  
  L6_2(L7_2, L8_2)
  return L2_2
end

L33_1.add_effect = L51_1

function L51_1(A0_2)
  local L1_2, L2_2
  L1_2 = false
  L2_2 = {}
  return L1_2, L2_2
end

L33_1.get_preload_resources_config = L51_1
L51_1 = L0_1.class
L52_1 = L24_1
L51_1 = L51_1(L52_1)
L51_1.name = "TestAnimationScene"
L51_1.on_pause_MouseButtonClick = nil
L51_1.on_autoplay_MouseButtonClick = nil

function L52_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L51_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  L1_2 = {}
  L1_2.fullscreen = true
  L1_2.name = "editor/gui.layout"
  A0_2.layout = L1_2
end

L51_1._init = L52_1

function L52_1(A0_2)
  local L1_2, L2_2
  A0_2.speed = 1
  L1_2 = application
  L1_2 = L1_2.thread
  L2_2 = A0_2.speed
  L1_2.Speed = L2_2
  L1_2 = L1_1
  L2_2 = L1_2
  L1_2 = L1_2.pop_current
  L1_2(L2_2)
end

L51_1.on_back_MouseButtonClick = L52_1

function L52_1(A0_2)
  local L1_2, L2_2
  A0_2.frame = 0
  L1_2 = A0_2.battle_model
  L2_2 = L1_2
  L1_2 = L1_2.hero_move_left
  L1_2(L2_2)
end

L51_1.on_move_left_MouseButtonClick = L52_1

function L52_1(A0_2)
  local L1_2, L2_2
  A0_2.frame = 0
  L1_2 = A0_2.battle_model
  L2_2 = L1_2
  L1_2 = L1_2.hero_move_right
  L1_2(L2_2)
end

L51_1.on_move_right_MouseButtonClick = L52_1

function L52_1(A0_2)
  local L1_2, L2_2
  A0_2.frame = 0
  L1_2 = A0_2.battle_model
  L2_2 = L1_2
  L1_2 = L1_2.hero_idle
  L1_2(L2_2)
end

L51_1.on_idle_MouseButtonClick = L52_1

function L52_1(A0_2)
  local L1_2, L2_2
  A0_2.frame = 0
  L1_2 = A0_2.battle_model
  L2_2 = L1_2
  L1_2 = L1_2.hero_hurt
  L1_2(L2_2)
end

L51_1.on_hurt_MouseButtonClick = L52_1

function L52_1(A0_2)
  local L1_2, L2_2, L3_2
  A0_2.frame = 0
  L1_2 = A0_2.battle_model
  L2_2 = L1_2
  L1_2 = L1_2.hero_die
  L3_2 = A0_2.frame_mode
  L1_2(L2_2, L3_2)
end

L51_1.on_die_MouseButtonClick = L52_1

function L52_1(A0_2)
  local L1_2, L2_2
  A0_2.frame = 0
  L1_2 = A0_2.battle_model
  L2_2 = L1_2
  L1_2 = L1_2.hero_win
  L1_2(L2_2)
end

L51_1.on_win_MouseButtonClick = L52_1

function L52_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  A0_2.frame = 0
  L4_2 = A0_2.battle_model
  L5_2 = L4_2
  L4_2 = L4_2.get_specific_hero
  L6_2 = L36_1
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L6_2 = L4_2
    L5_2 = L4_2.can_cast_manual_skill
    L5_2 = L5_2(L6_2)
    if L5_2 then
      L5_2 = A0_2.battle
      L6_2 = L5_2
      L5_2 = L5_2.activate_use_hero
      L7_2 = L4_2
      L8_2 = {}
      L9_2 = A2_2
      L10_2 = A3_2
      L8_2[1] = L9_2
      L8_2[2] = L10_2
      L5_2(L6_2, L7_2, L8_2)
      A0_2._active_use_hero_button = L4_2
    end
  end
end

L51_1.on_ult_MouseButtonPressed = L52_1

function L52_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  A0_2.frame = 0
  L4_2 = A0_2._active_use_hero_button
  if L4_2 then
    L4_2 = true
    L5_2 = A1_2.absoluteRect
    L6_2 = L5_2
    L5_2 = L5_2.inside
    L7_2 = {}
    L8_2 = A2_2
    L9_2 = A3_2
    L7_2[1] = L8_2
    L7_2[2] = L9_2
    L5_2 = L5_2(L6_2, L7_2)
    if L5_2 then
      L5_2 = A0_2.battle
      L6_2 = L5_2
      L5_2 = L5_2.deactivate_use_hero
      L5_2 = L5_2(L6_2)
      L4_2 = L5_2
    end
    if L4_2 then
      L5_2 = A0_2._active_use_hero_button
      L6_2 = L5_2
      L5_2 = L5_2.cast_manual_skill
      L7_2 = A0_2.battle
      L8_2 = L7_2
      L7_2 = L7_2.get_target_position
      L7_2, L8_2, L9_2 = L7_2(L8_2)
      L5_2(L6_2, L7_2, L8_2, L9_2)
    end
    L5_2 = A0_2.battle
    L6_2 = L5_2
    L5_2 = L5_2.deactivate_use_hero
    L5_2(L6_2)
    A0_2._active_use_hero_button = nil
  else
    L4_2 = A0_2.battle_model
    L5_2 = L4_2
    L4_2 = L4_2.hero_ult
    L4_2(L5_2)
  end
end

L51_1.on_ult_MouseButtonReleased = L52_1

function L52_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L1_2 = A0_2.foreach_alive_unit
  L3_2 = L6_1.camp
  L3_2 = L3_2.left
  L1_2, L2_2, L3_2 = L1_2(L2_2, L3_2)
  for L4_2 in L1_2, L2_2, L3_2 do
    L5_2 = L4_2.delegate
    L6_2 = L5_2
    L5_2 = L5_2.start_animation
    L7_2 = "ability"
    L8_2 = false
    L5_2(L6_2, L7_2, L8_2)
    L5_2 = L4_2.delegate
    L6_2 = L5_2
    L5_2 = L5_2.add_animation
    L7_2 = "Idle"
    L8_2 = true
    L5_2(L6_2, L7_2, L8_2)
  end
end

L32_1.hero_ability = L52_1

function L52_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L30_1
  L3_2 = A1_2
  return L2_2(L3_2)
end

L32_1.create_pet = L52_1

function L52_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L31_1
  L3_2 = A1_2
  return L2_2(L3_2)
end

L32_1.create_titan = L52_1

function L52_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2
  A0_2.frame = 0
  L4_2 = A0_2.battle_model
  L5_2 = L4_2
  L4_2 = L4_2.hero_ability
  L4_2(L5_2)
end

L51_1.on_ability_MouseButtonReleased = L52_1

function L52_1(A0_2)
  local L1_2
  A0_2.frame = 0
end

L51_1.on_ult_MouseButtonClick = L52_1

function L52_1(A0_2)
  local L1_2, L2_2
  A0_2.frame = 0
  L1_2 = A0_2.battle_model
  L2_2 = L1_2
  L1_2 = L1_2.hero_birth
  L1_2(L2_2)
end

L51_1.on_birth_MouseButtonClick = L52_1

function L52_1(A0_2)
  local L1_2, L2_2
  A0_2.frame = 0
  L1_2 = A0_2.unit
  L1_2 = L1_2.resonance
  if L1_2 then
    L1_2 = A0_2.unit
    L1_2 = L1_2.resonance
    L2_2 = L1_2
    L1_2 = L1_2.activate
    L1_2(L2_2)
  end
end

L51_1.on_resonance_MouseButtonClick = L52_1

function L52_1(A0_2)
  local L1_2, L2_2
  A0_2.frame = 0
  L1_2 = A0_2.battle_model
  L2_2 = L1_2
  L1_2 = L1_2.hero_run_on_place
  L1_2(L2_2)
end

L51_1.on_run_on_place_MouseButtonClick = L52_1

function L52_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.battle_model
  L2_2 = L1_2
  L1_2 = L1_2.monsters_move_left
  L1_2(L2_2)
end

L51_1.on_m_move_left_MouseButtonClick = L52_1

function L52_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.battle_model
  L2_2 = L1_2
  L1_2 = L1_2.monsters_idle
  L1_2(L2_2)
end

L51_1.on_m_idle_MouseButtonClick = L52_1

function L52_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.battle_model
  L2_2 = L1_2
  L1_2 = L1_2.monsters_move_right
  L1_2(L2_2)
end

L51_1.on_m_move_right_MouseButtonClick = L52_1

function L52_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.battle_model
  L2_2 = L1_2
  L1_2 = L1_2.monsters_ult
  L3_2 = 1
  L1_2(L2_2, L3_2)
end

L51_1.on_m_ult_1_MouseButtonClick = L52_1

function L52_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.battle_model
  L2_2 = L1_2
  L1_2 = L1_2.monsters_ult
  L3_2 = 2
  L1_2(L2_2, L3_2)
end

L51_1.on_m_ult_2_MouseButtonClick = L52_1

function L52_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.battle_model
  L2_2 = L1_2
  L1_2 = L1_2.monsters_ult
  L3_2 = 3
  L1_2(L2_2, L3_2)
end

L51_1.on_m_ult_3_MouseButtonClick = L52_1

function L52_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.battle_model
  L2_2 = L1_2
  L1_2 = L1_2.monsters_atk
  L3_2 = 1
  L1_2(L2_2, L3_2)
end

L51_1.on_m_atk_1_MouseButtonClick = L52_1

function L52_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.battle_model
  L2_2 = L1_2
  L1_2 = L1_2.monsters_atk
  L3_2 = 2
  L1_2(L2_2, L3_2)
end

L51_1.on_m_atk_2_MouseButtonClick = L52_1

function L52_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.battle_model
  L2_2 = L1_2
  L1_2 = L1_2.monsters_atk
  L3_2 = 3
  L1_2(L2_2, L3_2)
end

L51_1.on_m_atk_3_MouseButtonClick = L52_1

function L52_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.select_monster
  L3_2 = 1
  L1_2(L2_2, L3_2)
end

L51_1.on_m_sel_1_MouseButtonClick = L52_1

function L52_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.select_monster
  L3_2 = 2
  L1_2(L2_2, L3_2)
end

L51_1.on_m_sel_2_MouseButtonClick = L52_1

function L52_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.select_monster
  L3_2 = 3
  L1_2(L2_2, L3_2)
end

L51_1.on_m_sel_3_MouseButtonClick = L52_1

function L52_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L14_1
  L2_2 = L36_1
  L3_2 = L37_1
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = application
  L2_2 = L2_2.thread
  L3_2 = L2_2
  L2_2 = L2_2.AddThread
  
  function L4_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = L1_2
    L1_3 = L0_3
    L0_3 = L0_3.show
    L0_3(L1_3)
    L0_3 = L1_2
    L1_3 = L0_3
    L0_3 = L0_3.wait_close
    L0_3(L1_3)
    L0_3 = L1_2.skin_id
    if L0_3 then
      L0_3 = L37_1
      L0_3 = not L0_3
      if L0_3 then
        L1_3 = L1_2.skin_id
        L37_1 = L1_3
        L1_3 = false
        L45_1 = L1_3
        L1_3 = L1_1
        L2_3 = L1_3
        L1_3 = L1_3.pop_current
        L1_3(L2_3)
        L1_3 = A0_2
        L2_3 = L1_3
        L1_3 = L1_3.show_scene
        L3_3 = "TestAnimationScene"
        L1_3(L2_3, L3_3)
      end
    end
  end
  
  L2_2(L3_2, L4_2)
end

L51_1.on_skins_MouseButtonClick = L52_1

function L52_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L15_1
  L2_2 = L2_2()
  L3_2 = application
  L3_2 = L3_2.thread
  L4_2 = L3_2
  L3_2 = L3_2.AddThread
  
  function L5_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = L2_2
    L1_3 = L0_3
    L0_3 = L0_3.show
    L0_3(L1_3)
    L0_3 = L2_2
    L1_3 = L0_3
    L0_3 = L0_3.wait_close
    L0_3(L1_3)
    L0_3 = L2_2.background
    if L0_3 then
      L0_3 = L2_2.background
      L34_1 = L0_3
    end
    L0_3 = L2_2.hero_id
    if L0_3 then
      L0_3 = L17_1.units
      L0_3 = L0_3.by_id
      L1_3 = L2_2.hero_id
      L0_3 = L0_3[L1_3]
      if L0_3 then
        L1_3 = L0_3.unit_type
        L2_3 = L6_1.unit_type
        L2_3 = L2_3.titan
        if L1_3 == L2_3 then
          L1_3 = A1_2
          L2_3 = L2_2.hero_id
          L47_1[L1_3] = L2_3
      end
      elseif L0_3 then
        L1_3 = A1_2
        L2_3 = L2_2.hero_id
        L46_1[L1_3] = L2_3
      end
      L1_3 = false
      L44_1 = L1_3
      L1_3 = nil
      L42_1 = L1_3
      L1_3 = nil
      L43_1 = L1_3
      L1_3 = false
      L45_1 = L1_3
      L1_3 = L1_1
      L2_3 = L1_3
      L1_3 = L1_3.pop_current
      L1_3(L2_3)
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.show_scene
      L3_3 = "TestAnimationScene"
      L1_3(L2_3, L3_3)
    else
      L0_3 = L2_2.background
      if L0_3 then
        L0_3 = A0_2.battle
        L1_3 = L0_3
        L0_3 = L0_3.load_background
        L0_3(L1_3)
      end
    end
  end
  
  L3_2(L4_2, L5_2)
end

L51_1.select_monster = L52_1

function L52_1(A0_2)
  local L1_2, L2_2, L3_2
  A0_2.frame = 0
  L1_2 = A0_2.battle_model
  L2_2 = L1_2
  L1_2 = L1_2.hero_skill
  L3_2 = 1
  L1_2(L2_2, L3_2)
end

L51_1.on_skill1_MouseButtonClick = L52_1

function L52_1(A0_2)
  local L1_2, L2_2, L3_2
  A0_2.frame = 0
  L1_2 = A0_2.battle_model
  L2_2 = L1_2
  L1_2 = L1_2.hero_skill
  L3_2 = 2
  L1_2(L2_2, L3_2)
end

L51_1.on_skill2_MouseButtonClick = L52_1

function L52_1(A0_2)
  local L1_2, L2_2, L3_2
  A0_2.frame = 0
  L1_2 = A0_2.battle_model
  L2_2 = L1_2
  L1_2 = L1_2.hero_skill
  L3_2 = 3
  L1_2(L2_2, L3_2)
end

L51_1.on_skill3_MouseButtonClick = L52_1

function L52_1(A0_2)
  local L1_2, L2_2, L3_2
  A0_2.frame = 0
  L1_2 = A0_2.battle_model
  L2_2 = L1_2
  L1_2 = L1_2.hero_skill
  L3_2 = 4
  L1_2(L2_2, L3_2)
end

L51_1.on_skill4_MouseButtonClick = L52_1

function L52_1(A0_2)
  local L1_2, L2_2, L3_2
  A0_2.frame = 0
  L1_2 = A0_2.battle_model
  L2_2 = L1_2
  L1_2 = L1_2.hero_skill
  L3_2 = 5
  L1_2(L2_2, L3_2)
end

L51_1.on_skill5_MouseButtonClick = L52_1

function L52_1(A0_2)
  local L1_2, L2_2, L3_2
  A0_2.frame = 0
  L1_2 = A0_2.battle_model
  L2_2 = L1_2
  L1_2 = L1_2.hero_skill
  L3_2 = 6
  L1_2(L2_2, L3_2)
end

L51_1.on_skill6_MouseButtonClick = L52_1

function L52_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  A0_2.text_input_wnd_active = true
  L1_2 = L16_1
  L1_2 = L1_2()
  L2_2 = application
  L2_2 = L2_2.thread
  L3_2 = L2_2
  L2_2 = L2_2.AddThread
  
  function L4_2()
    local L0_3, L1_3
    L0_3 = L1_2
    L1_3 = L0_3
    L0_3 = L0_3.show
    L0_3(L1_3)
    L0_3 = L1_2
    L1_3 = L0_3
    L0_3 = L0_3.wait_close
    L0_3(L1_3)
    L0_3 = L1_2.closed
    if L0_3 then
      A0_2.text_input_wnd_active = false
    end
  end
  
  L2_2(L3_2, L4_2)
end

L51_1.on_Effects_MouseButtonClick = L52_1

function L52_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  A0_2.text_input_wnd_active = true
  L1_2 = L15_1
  L2_2 = L36_1
  L1_2 = L1_2(L2_2)
  L2_2 = application
  L2_2 = L2_2.thread
  L3_2 = L2_2
  L2_2 = L2_2.AddThread
  
  function L4_2()
    local L0_3, L1_3, L2_3
    L0_3 = L1_2
    L1_3 = L0_3
    L0_3 = L0_3.show
    L0_3(L1_3)
    L0_3 = L1_2
    L1_3 = L0_3
    L0_3 = L0_3.wait_close
    L0_3(L1_3)
    L0_3 = L1_2.background
    if L0_3 then
      L0_3 = L1_2.background
      L34_1 = L0_3
    end
    L0_3 = L1_2.hero_id
    if L0_3 then
      L0_3 = false
      L44_1 = L0_3
      L0_3 = L1_2.hero_id
      L36_1 = L0_3
      L0_3 = application
      L0_3 = L0_3.profile
      L1_3 = L36_1
      L0_3.editor_hero = L1_3
      L0_3 = nil
      L37_1 = L0_3
      L0_3 = nil
      L42_1 = L0_3
      L0_3 = nil
      L43_1 = L0_3
      L0_3 = false
      L45_1 = L0_3
      L0_3 = L1_1
      L1_3 = L0_3
      L0_3 = L0_3.pop_current
      L0_3(L1_3)
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.show_scene
      L2_3 = "TestAnimationScene"
      L0_3(L1_3, L2_3)
      A0_2.text_input_wnd_active = false
    else
      L0_3 = L1_2.background
      if L0_3 then
        L0_3 = A0_2.battle
        L1_3 = L0_3
        L0_3 = L0_3.load_background
        L0_3(L1_3)
      end
    end
  end
  
  L2_2(L3_2, L4_2)
end

L51_1.on_Select_MouseButtonClick = L52_1

function L52_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.speed
  if L1_2 == 1 then
    A0_2.speed = 0.5
    L1_2 = A0_2.gui
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "Speed"
    L1_2 = L1_2(L2_2, L3_2)
    L1_2.caption = [[
Make
Fast]]
  else
    L1_2 = A0_2.speed
    if L1_2 == 0.5 then
      A0_2.speed = 1
      L1_2 = A0_2.gui
      L2_2 = L1_2
      L1_2 = L1_2.findWidget
      L3_2 = "Speed"
      L1_2 = L1_2(L2_2, L3_2)
      L1_2.caption = [[
Make
Slow]]
    end
  end
  L1_2 = application
  L1_2 = L1_2.thread
  L2_2 = A0_2.speed
  L1_2.Speed = L2_2
end

L51_1.on_Speed_MouseButtonClick = L52_1

function L52_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.frame_mode
  if L1_2 then
    A0_2.frame_mode = false
    L1_2 = A0_2.gui
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "f_left"
    L1_2 = L1_2(L2_2, L3_2)
    L1_2.visible = false
    L1_2 = A0_2.gui
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "f_right"
    L1_2 = L1_2(L2_2, L3_2)
    L1_2.visible = false
    L1_2 = application
    L1_2 = L1_2.thread
    L2_2 = A0_2.speed
    L1_2.Speed = L2_2
  else
    A0_2.frame_mode = true
    L1_2 = A0_2.gui
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "f_right"
    L1_2 = L1_2(L2_2, L3_2)
    L1_2.visible = true
    L1_2 = application
    L1_2 = L1_2.thread
    L1_2.Speed = 0
    L1_2 = A0_2.battle_model
    L2_2 = L1_2
    L1_2 = L1_2.foreach_alive_unit
    L3_2 = L6_1.camp
    L3_2 = L3_2.left
    L1_2, L2_2, L3_2 = L1_2(L2_2, L3_2)
    for L4_2 in L1_2, L2_2, L3_2 do
      A0_2.frame = 0
    end
  end
end

L51_1.on_Frame_MouseButtonClick = L52_1

function L52_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.battle_model
  L2_2 = L1_2
  L1_2 = L1_2.foreach_alive_unit
  L3_2 = L6_1.camp
  L3_2 = L3_2.left
  L1_2, L2_2, L3_2 = L1_2(L2_2, L3_2)
  for L4_2 in L1_2, L2_2, L3_2 do
    L5_2 = L4_2.def
    L5_2 = L5_2.version
    if not L5_2 then
      L5_2 = A0_2.unit
      L5_2 = L5_2.def
      L5_2 = L5_2.version
      if 0 ~= L5_2 then
        goto lbl_22
      end
    end
    L5_2 = A0_2.frame
    if 0 < L5_2 then
      L5_2 = A0_2.frame
      L5_2 = L5_2 - 1
      A0_2.frame = L5_2
    end
    ::lbl_22::
    L5_2 = L4_2.delegate
    L5_2 = L5_2.skeleton
    L5_2 = L5_2.controller
    L6_2 = L5_2
    L5_2 = L5_2.SetFrame
    L7_2 = A0_2.frame
    L5_2(L6_2, L7_2)
  end
end

L51_1.on_f_left_MouseButtonClick = L52_1

function L52_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = application
  L1_2 = L1_2.thread
  L2_2 = L1_2
  L1_2 = L1_2.AddThread
  
  function L3_2()
    local L0_3, L1_3
    L0_3 = application
    L0_3 = L0_3.thread
    L1_3 = A0_2.speed
    L0_3.Speed = L1_3
    L0_3 = L0_1.pause
    L1_3 = 0.03333333333333333
    L0_3(L1_3)
    L0_3 = application
    L0_3 = L0_3.thread
    L0_3.Speed = 0
  end
  
  L1_2(L2_2, L3_2)
end

L51_1.on_f_right_MouseButtonClick = L52_1

function L52_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L45_1
  if L1_2 then
    L1_2 = nil
    L42_1 = L1_2
    L1_2 = false
    L45_1 = L1_2
    L1_2 = false
    L44_1 = L1_2
    L1_2 = L1_1
    L2_2 = L1_2
    L1_2 = L1_2.pop_current
    L1_2(L2_2)
    L2_2 = A0_2
    L1_2 = A0_2.show_scene
    L3_2 = "TestAnimationScene"
    L1_2(L2_2, L3_2)
  else
    L1_2 = L17_1.units
    L1_2 = L1_2.by_id
    L2_2 = L36_1
    L3_2 = L39_1
    L2_2 = L2_2 + L3_2
    L1_2 = L1_2[L2_2]
    if L1_2 then
      L2_2 = L36_1
      L3_2 = L39_1
      L2_2 = L2_2 + L3_2
      L42_1 = L2_2
      L2_2 = true
      L45_1 = L2_2
      L2_2 = false
      L44_1 = L2_2
      L2_2 = L1_1
      L3_2 = L2_2
      L2_2 = L2_2.pop_current
      L2_2(L3_2)
      L3_2 = A0_2
      L2_2 = A0_2.show_scene
      L4_2 = "TestAnimationScene"
      L2_2(L3_2, L4_2)
    else
      L2_2 = L5_1.show
      L3_2 = {}
      L3_2.text = "There is no previous version"
      L2_2(L3_2)
    end
  end
end

L51_1.on_Prev_version_MouseButtonClick = L52_1

function L52_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L43_1
  if L1_2 then
    L1_2 = nil
    L43_1 = L1_2
  else
    L1_2 = 1
    L43_1 = L1_2
  end
  L1_2 = L1_1
  L2_2 = L1_2
  L1_2 = L1_2.pop_current
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.show_scene
  L3_2 = "TestAnimationScene"
  L1_2(L2_2, L3_2)
end

L51_1.on_ally_MouseButtonClick = L52_1

function L52_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L35_1
  if L1_2 then
    L1_2 = false
    L35_1 = L1_2
  else
    L1_2 = true
    L35_1 = L1_2
  end
  L1_2 = L1_1
  L2_2 = L1_2
  L1_2 = L1_2.pop_current
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.show_scene
  L3_2 = "TestAnimationScene"
  L1_2(L2_2, L3_2)
end

L51_1.on_Fight_MouseButtonClick = L52_1

function L52_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = "${prefix}_${unit}_${skill}.png"
  L3_2 = A0_2
  L2_2 = A0_2.startup_prefix
  L2_2 = L2_2(L3_2)
  L3_2 = application
  L3_2 = L3_2.app
  L4_2 = L3_2
  L3_2 = L3_2.SaveScreenshot
  L5_2 = L0_1.format
  L6_2 = {}
  L7_2 = L1_2
  L6_2.prefix = L2_2
  L8_2 = TRSTR
  L9_2 = "hero."
  L10_2 = L36_1
  L11_2 = ".name"
  L9_2 = L9_2 .. L10_2 .. L11_2
  L8_2 = L8_2[L9_2]
  L6_2.unit = L8_2
  L8_2 = A0_2.unit
  L8_2 = L8_2.delegate
  L8_2 = L8_2.effect_name
  L6_2.skill = L8_2
  L6_2[1] = L7_2
  L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2 = L5_2(L6_2)
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
end

L51_1.on_screenshot_MouseButtonClick = L52_1

function L52_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L17_1.units
  L1_2 = L1_2.by_id
  L2_2 = L36_1
  L1_2 = L1_2[L2_2]
  L2_2 = L1_2.unit_type
  L3_2 = L6_1.unit_type
  L3_2 = L3_2.titan
  L2_2 = L2_2 == L3_2
  is_titan = L2_2
  L2_2 = require
  L3_2 = "editor.select_relic"
  L2_2 = L2_2(L3_2)
  A0_2.text_input_wnd_active = true
  L4_2 = A0_2
  L3_2 = A0_2.start_thread
  
  function L5_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = L2_2
    L1_3 = is_titan
    L0_3 = L0_3(L1_3)
    L2_3 = L0_3
    L1_3 = L0_3.show
    L1_3(L2_3)
    L2_3 = L0_3
    L1_3 = L0_3.wait_close
    L1_3(L2_3)
    L1_3 = L0_3.relic
    if L1_3 then
      L1_3 = L0_3.relic
      L1_3 = L1_3.id
      L38_1 = L1_3
    end
    L1_3 = L0_3.closed
    if L1_3 then
      A0_2.text_input_wnd_active = false
    end
    L1_3 = L1_1
    L2_3 = L1_3
    L1_3 = L1_3.pop_current
    L1_3(L2_3)
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.show_scene
    L3_3 = "TestAnimationScene"
    L1_3(L2_3, L3_3)
  end
  
  L3_2(L4_2, L5_2)
end

L51_1.on_relic_MouseButtonClick = L52_1
L52_1 = false
L53_1 = nil
L54_1 = {}
L54_1.HeroFlame_atk4 = true
L54_1.HeroRobotShooter_atk3 = true
L54_1.MonsShooter2_atk2 = true
L54_1.MonsShooter2_atk = true

function L55_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L52_1
  L1_2 = not L1_2
  L52_1 = L1_2
  L1_2 = L52_1
  if L1_2 then
    L1_2 = Sandbox
    L1_2 = L1_2.LuaThread
    
    function L2_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3
      L0_3 = "${prefix}_${unit}_${skill}.mov"
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.startup_prefix
      L1_3 = L1_3(L2_3)
      L2_3 = A0_2
      
      function L3_3(A0_4)
        local L1_4, L2_4, L3_4
        L1_4 = false
        L44_1 = L1_4
        L36_1 = A0_4
        L1_4 = nil
        L42_1 = L1_4
        L1_4 = nil
        L43_1 = L1_4
        L1_4 = false
        L45_1 = L1_4
        L1_4 = L1_1
        L2_4 = L1_4
        L1_4 = L1_4.pop_current
        L1_4(L2_4)
        L1_4 = L1_1
        L2_4 = L1_4
        L1_4 = L1_4.present
        L3_4 = "TestAnimationScene"
        L1_4 = L1_4(L2_4, L3_4)
        L2_3 = L1_4
      end
      
      L4_3 = L2_3.gui
      L5_3 = L4_3
      L4_3 = L4_3.findWidget
      L6_3 = "toggle_recording"
      L4_3 = L4_3(L5_3, L6_3)
      L4_3.caption = "Stop Recording"
      L4_3 = pairs
      L5_3 = L17_1.units
      L5_3 = L5_3.by_id
      L4_3, L5_3, L6_3 = L4_3(L5_3)
      for L7_3, L8_3 in L4_3, L5_3, L6_3 do
        if L7_3 < 100000 then
          L9_3 = L17_1
          L10_3 = L9_3
          L9_3 = L9_3.is_hero_disabled
          L11_3 = L8_3
          L9_3 = L9_3(L10_3, L11_3)
          if not L9_3 then
            L9_3 = L8_3.is_patched
            if L9_3 then
              L9_3 = L8_3.version
              if L9_3 then
                L9_3 = L8_3.version
                if 0 < L9_3 then
                  L9_3 = L8_3.unit_type
                  L10_3 = L6_1.unit_type
                  L10_3 = L10_3.hero
                  if L9_3 ~= L10_3 then
                    L9_3 = L8_3.unit_type
                    L10_3 = L6_1.unit_type
                    L10_3 = L10_3.monster
                    if L9_3 ~= L10_3 then
                      goto lbl_47
                    end
                  end
                  L9_3 = pcall
                  
                  function L10_3()
                    local L0_4, L1_4, L2_4, L3_4, L4_4, L5_4, L6_4, L7_4, L8_4, L9_4, L10_4, L11_4, L12_4, L13_4, L14_4
                    L0_4 = L3_3
                    L1_4 = L7_3
                    L0_4(L1_4)
                    L0_4 = ipairs
                    L1_4 = L2_3.unit
                    L1_4 = L1_4.skill_list
                    L0_4, L1_4, L2_4 = L0_4(L1_4)
                    for L3_4, L4_4 in L0_4, L1_4, L2_4 do
                      L5_4 = L8_3.name
                      L6_4 = "."
                      L7_4 = L4_4.name
                      L5_4 = L5_4 .. L6_4 .. L7_4
                      L6_4 = log
                      L6_4 = L6_4.debug
                      L7_4 = "capture video: "
                      L8_4 = L5_4
                      L7_4 = L7_4 .. L8_4
                      L6_4(L7_4)
                      L6_4 = L2_3.gui
                      L7_4 = L6_4
                      L6_4 = L6_4.findWidget
                      L8_4 = "lable"
                      L6_4 = L6_4(L7_4, L8_4)
                      L7_4 = "capture: "
                      L8_4 = L5_4
                      L7_4 = L7_4 .. L8_4
                      L6_4.caption = L7_4
                      L6_4 = L4_4.name
                      L6_4 = L54_1[L6_4]
                      if not L6_4 then
                        L6_4 = L3_3
                        L7_4 = L7_3
                        L6_4(L7_4)
                        L6_4 = L2_3.battle_model
                        L7_4 = L6_4
                        L6_4 = L6_4.hero_idle
                        L6_4(L7_4)
                        L6_4 = L0_1.pause
                        L7_4 = 0.5
                        L6_4(L7_4)
                        L6_4 = application
                        L6_4 = L6_4.app
                        L7_4 = L6_4
                        L6_4 = L6_4.StartRecording
                        L8_4 = L0_1.format
                        L9_4 = {}
                        L10_4 = L0_3
                        L11_4 = L1_3
                        L9_4.prefix = L11_4
                        L11_4 = TRSTR
                        L12_4 = "hero."
                        L13_4 = L36_1
                        L14_4 = ".name"
                        L12_4 = L12_4 .. L13_4 .. L14_4
                        L11_4 = L11_4[L12_4]
                        L9_4.unit = L11_4
                        L11_4 = L4_4.name
                        L9_4.skill = L11_4
                        L9_4[1] = L10_4
                        L8_4, L9_4, L10_4, L11_4, L12_4, L13_4, L14_4 = L8_4(L9_4)
                        L6_4(L7_4, L8_4, L9_4, L10_4, L11_4, L12_4, L13_4, L14_4)
                        L6_4 = L0_1.pause
                        L7_4 = 0.5
                        L6_4(L7_4)
                        L6_4 = L2_3.battle_model
                        L7_4 = L6_4
                        L6_4 = L6_4.hero_skill
                        L8_4 = L3_4
                        L6_4(L7_4, L8_4)
                        while true do
                          L6_4 = L2_3.unit
                          L6_4 = L6_4.state
                          L7_4 = L6_1.unit_state
                          L7_4 = L7_4.attack
                          if L6_4 ~= L7_4 then
                            break
                          end
                          L6_4 = coroutine
                          L6_4 = L6_4.yield
                          L6_4()
                        end
                        L6_4 = L2_3.battle_model
                        L7_4 = L6_4
                        L6_4 = L6_4.hero_idle
                        L6_4(L7_4)
                        L6_4 = L0_1.pause
                        L7_4 = 0.5
                        L6_4(L7_4)
                        L6_4 = application
                        L6_4 = L6_4.app
                        L7_4 = L6_4
                        L6_4 = L6_4.StopRecording
                        L6_4(L7_4)
                      end
                      L6_4 = L52_1
                      if not L6_4 then
                        L6_4 = L2_3.gui
                        L7_4 = L6_4
                        L6_4 = L6_4.findWidget
                        L8_4 = "lable"
                        L6_4 = L6_4(L7_4, L8_4)
                        L6_4.caption = "capture canceled"
                        L6_4 = L2_3.gui
                        L7_4 = L6_4
                        L6_4 = L6_4.findWidget
                        L8_4 = "toggle_recording"
                        L6_4 = L6_4(L7_4, L8_4)
                        L6_4.caption = "Record"
                        L6_4 = application
                        L6_4 = L6_4.thread
                        L7_4 = L6_4
                        L6_4 = L6_4.RemoveThread
                        L8_4 = L53_1
                        L6_4(L7_4, L8_4)
                        L6_4 = nil
                        L53_1 = L6_4
                        return
                      end
                    end
                  end
                  
                  L9_3(L10_3)
                end
              end
            end
          end
        end
        ::lbl_47::
        L9_3 = L52_1
        if not L9_3 then
          L9_3 = L2_3.gui
          L10_3 = L9_3
          L9_3 = L9_3.findWidget
          L11_3 = "lable"
          L9_3 = L9_3(L10_3, L11_3)
          L9_3.caption = "capture canceled"
          L9_3 = L2_3.gui
          L10_3 = L9_3
          L9_3 = L9_3.findWidget
          L11_3 = "toggle_recording"
          L9_3 = L9_3(L10_3, L11_3)
          L9_3.caption = "Record"
          L9_3 = application
          L9_3 = L9_3.thread
          L10_3 = L9_3
          L9_3 = L9_3.RemoveThread
          L11_3 = L53_1
          L9_3(L10_3, L11_3)
          L9_3 = nil
          L53_1 = L9_3
          return
        end
      end
      L4_3 = L2_3.gui
      L5_3 = L4_3
      L4_3 = L4_3.findWidget
      L6_3 = "lable"
      L4_3 = L4_3(L5_3, L6_3)
      L4_3.caption = "capture complete"
      L4_3 = L2_3.gui
      L5_3 = L4_3
      L4_3 = L4_3.findWidget
      L6_3 = "toggle_recording"
      L4_3 = L4_3(L5_3, L6_3)
      L4_3.caption = "Record"
      L4_3 = nil
      L53_1 = L4_3
    end
    
    L1_2 = L1_2(L2_2)
    L53_1 = L1_2
    L1_2 = application
    L1_2 = L1_2.thread
    L2_2 = L1_2
    L1_2 = L1_2.AddThread
    L3_2 = L53_1
    L1_2(L2_2, L3_2)
  else
    L1_2 = A0_2.gui
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "toggle_recording"
    L1_2 = L1_2(L2_2, L3_2)
    L1_2.caption = "stopping"
  end
end

L51_1.on_toggle_recording_MouseButtonClick = L55_1

function L55_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L51_1.baseclass
  L1_2 = L1_2.present
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  A0_2.speed = 1
  L1_2 = application
  L1_2 = L1_2.thread
  L2_2 = A0_2.speed
  L1_2.Speed = L2_2
  L2_2 = A0_2
  L1_2 = A0_2.prepare_anim
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.prepare_gui
  L1_2(L2_2)
  L1_2 = A0_2.gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "toggle_recording"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
  L1_2 = A0_2.gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "screenshot"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
end

L51_1.present = L55_1

function L55_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  A0_2.unit = nil
  L1_2 = A0_2.battle_model
  L2_2 = L1_2
  L1_2 = L1_2.foreach_alive_unit
  L3_2 = L6_1.camp
  L3_2 = L3_2.left
  L1_2, L2_2, L3_2 = L1_2(L2_2, L3_2)
  for L4_2 in L1_2, L2_2, L3_2 do
    L5_2 = L4_2.def
    L5_2 = L5_2.id
    L6_2 = L36_1
    L7_2 = L39_1
    L6_2 = L6_2 % L7_2
    if L5_2 == L6_2 then
      A0_2.unit = L4_2
      break
    end
  end
  L1_2 = A0_2.unit
  if not L1_2 then
    L1_2 = A0_2.battle_model
    L2_2 = L1_2
    L1_2 = L1_2.get_pets_list
    L3_2 = L6_1.camp
    L3_2 = L3_2.left
    L1_2 = L1_2(L2_2, L3_2)
    L2_2 = ipairs
    L3_2 = L1_2
    L2_2, L3_2, L4_2 = L2_2(L3_2)
    for L5_2, L6_2 in L2_2, L3_2, L4_2 do
      L7_2 = L6_2.def
      L7_2 = L7_2.id
      L8_2 = L36_1
      L9_2 = L39_1
      L8_2 = L8_2 % L9_2
      if L7_2 == L8_2 then
        A0_2.unit = L6_2
        break
      end
    end
  end
  L1_2 = L45_1
  if L1_2 then
    L1_2 = 0
    L2_2 = {}
    L3_2 = A0_2.battle_model
    L4_2 = L3_2
    L3_2 = L3_2.foreach_alive_unit
    L5_2 = L6_1.camp
    L5_2 = L5_2.left
    L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
    for L6_2 in L3_2, L4_2, L5_2 do
      L7_2 = L6_2.def
      L7_2 = L7_2.version
      if L1_2 < L7_2 then
        L7_2 = L6_2.def
        L1_2 = L7_2.version
      end
    end
    L3_2 = A0_2.battle_model
    L4_2 = L3_2
    L3_2 = L3_2.foreach_alive_unit
    L5_2 = L6_1.camp
    L5_2 = L5_2.left
    L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
    for L6_2 in L3_2, L4_2, L5_2 do
      L7_2 = L6_2.def
      L7_2 = L7_2.version
      if L1_2 == L7_2 then
        L7_2 = L0_1.copy
        L8_2 = L6_2.position
        L7_2 = L7_2(L8_2)
        L2_2 = L7_2
        A0_2.unit = L6_2
      end
    end
    L3_2 = A0_2.battle_model
    L4_2 = L3_2
    L3_2 = L3_2.foreach_alive_unit
    L5_2 = L6_1.camp
    L5_2 = L5_2.left
    L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
    for L6_2 in L3_2, L4_2, L5_2 do
      L7_2 = L6_2.def
      L7_2 = L7_2.version
      if L1_2 ~= L7_2 then
        L7_2 = L6_2.position
        L8_2 = L2_2[1]
        L7_2[1] = L8_2
        L7_2 = L6_2.position
        L8_2 = L2_2[2]
        L8_2 = L8_2 - 120
        L7_2[2] = L8_2
      end
    end
  end
  L1_2 = A0_2.unit
  L1_2 = L1_2.hp
  A0_2.current_hp = L1_2
  L1_2 = L35_1
  if not L1_2 then
    L1_2 = A0_2.battle_model
    L2_2 = L1_2
    L1_2 = L1_2.foreach_alive_unit
    L3_2 = L6_1.camp
    L3_2 = L3_2.left
    L1_2, L2_2, L3_2 = L1_2(L2_2, L3_2)
    for L4_2 in L1_2, L2_2, L3_2 do
      L5_2 = L4_2.position
      L6_2 = math
      L6_2 = L6_2.max
      L7_2 = L4_2.position
      L7_2 = L7_2[1]
      L7_2 = L7_2 + 250
      L8_2 = L4_2.basic_skill
      L8_2 = L8_2.max_range
      L8_2 = 550 - L8_2
      L6_2 = L6_2(L7_2, L8_2)
      L5_2[1] = L6_2
    end
    L1_2 = A0_2.battle_model
    L2_2 = L1_2
    L1_2 = L1_2.foreach_alive_unit
    L3_2 = L6_1.camp
    L3_2 = L3_2.right
    L1_2, L2_2, L3_2 = L1_2(L2_2, L3_2)
    for L4_2 in L1_2, L2_2, L3_2 do
      L5_2 = L4_2.position
      L6_2 = L4_2.position
      L6_2 = L6_2[1]
      L6_2 = L6_2 - 250
      L5_2[1] = L6_2
    end
  end
  L1_2 = A0_2.gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "animate_select_target"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
  L2_2 = A0_2.battle_model
  L3_2 = L2_2
  L2_2 = L2_2.get_specific_hero
  L4_2 = L36_1
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L4_2 = L2_2
    L3_2 = L2_2.get_manual_skill_select_type
    L3_2 = L3_2(L4_2)
    L4_2 = L6_1.skill_target_select_type
    L4_2 = L4_2.none
    if L3_2 ~= L4_2 then
      L1_2.visible = true
    end
  end
end

L51_1.prepare_anim = L55_1

function L55_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L1_2 = ipairs
  L2_2 = A0_2.unit
  L2_2 = L2_2.skill_list
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = assert
    L7_2 = A0_2.gui
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "skill"
    L10_2 = tostring
    L11_2 = L4_2
    L10_2 = L10_2(L11_2)
    L9_2 = L9_2 .. L10_2
    L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2 = L7_2(L8_2, L9_2)
    L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
    L7_2 = L5_2.def
    L7_2 = L7_2.name
    L6_2.caption = L7_2
    L7_2 = L5_2.def
    L7_2 = L7_2.cd
    if 999 <= L7_2 then
      L6_2.enabled = false
    end
  end
  L1_2 = A0_2.unit
  L1_2 = L1_2.skill_list
  L1_2 = #L1_2
  L1_2 = L1_2 + 1
  L2_2 = 6
  L3_2 = 1
  for L4_2 = L1_2, L2_2, L3_2 do
    L5_2 = assert
    L6_2 = A0_2.gui
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "skill"
    L9_2 = tostring
    L10_2 = L4_2
    L9_2 = L9_2(L10_2)
    L8_2 = L8_2 .. L9_2
    L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2 = L6_2(L7_2, L8_2)
    L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
    L5_2.visible = false
  end
  L1_2 = L17_1.units
  L1_2 = L1_2.by_id
  L2_2 = L36_1
  L1_2 = L1_2[L2_2]
  L2_2 = L1_2.skelet
  L3_2 = {}
  L4_2 = L6_1.unit_type
  L4_2 = L4_2.hero
  L3_2[L4_2] = "hero"
  L4_2 = L6_1.unit_type
  L4_2 = L4_2.monster
  L3_2[L4_2] = "hero"
  L4_2 = L6_1.unit_type
  L4_2 = L4_2.titan
  L3_2[L4_2] = "titan"
  L4_2 = L6_1.unit_type
  L4_2 = L4_2.pet
  L3_2[L4_2] = "pet"
  L4_2 = L1_2.unit_type
  L4_2 = L3_2[L4_2]
  if L4_2 then
    L5_2 = A0_2.gui
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "lable"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = TRSTR
    L7_2 = L4_2
    L8_2 = "."
    L9_2 = L36_1
    L10_2 = ".name"
    L7_2 = L7_2 .. L8_2 .. L9_2 .. L10_2
    L6_2 = L6_2[L7_2]
    L5_2.caption = L6_2
  end
  L5_2 = nil
  L6_2 = nil
  L7_2 = nil
  if L2_2 then
    L8_2 = L17_1
    L9_2 = L8_2
    L8_2 = L8_2.get_animations_info
    L10_2 = L2_2
    L8_2 = L8_2(L9_2, L10_2)
    if L8_2 then
      L8_2 = L17_1
      L9_2 = L8_2
      L8_2 = L8_2.get_animations_info
      L10_2 = L2_2
      L8_2 = L8_2(L9_2, L10_2)
      L8_2 = L8_2.anim
      L5_2 = L8_2.Cheer
      L8_2 = L17_1
      L9_2 = L8_2
      L8_2 = L8_2.get_animations_info
      L10_2 = L2_2
      L8_2 = L8_2(L9_2, L10_2)
      L8_2 = L8_2.anim
      L6_2 = L8_2.Birth
      L8_2 = L17_1
      L9_2 = L8_2
      L8_2 = L8_2.get_animations_info
      L10_2 = L2_2
      L8_2 = L8_2(L9_2, L10_2)
      L8_2 = L8_2.anim
      L7_2 = L8_2.ability
    end
  end
  if not L5_2 then
    L8_2 = A0_2.gui
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = "win"
    L8_2 = L8_2(L9_2, L10_2)
    L8_2.visible = false
  end
  if not L6_2 then
    L8_2 = A0_2.gui
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = "birth"
    L8_2 = L8_2(L9_2, L10_2)
    L8_2.visible = false
  end
  if L7_2 then
    L8_2 = A0_2.gui
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = "ult"
    L8_2 = L8_2(L9_2, L10_2)
    L8_2.visible = false
    L8_2 = A0_2.gui
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = "ability"
    L8_2 = L8_2(L9_2, L10_2)
    L8_2.visible = true
  else
    L8_2 = A0_2.gui
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = "ult"
    L8_2 = L8_2(L9_2, L10_2)
    L8_2.visible = true
    L8_2 = A0_2.gui
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = "ability"
    L8_2 = L8_2(L9_2, L10_2)
    L8_2.visible = false
  end
  L8_2 = A0_2.gui
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "resonance"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = A0_2.unit
  L9_2 = L9_2.resonance
  L9_2 = L9_2 ~= nil
  L8_2.visible = L9_2
  L9_2 = {}
  if L6_2 then
    L10_2 = 200
    if L10_2 then
      goto lbl_161
    end
  end
  L10_2 = 150
  ::lbl_161::
  L11_2 = L8_2.position
  L11_2 = L11_2.top
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L8_2.position = L9_2
  A0_2.frame_mode = false
  L9_2 = A0_2.gui
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "f_left"
  L9_2 = L9_2(L10_2, L11_2)
  L9_2.visible = false
  L9_2 = A0_2.gui
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "f_right"
  L9_2 = L9_2(L10_2, L11_2)
  L9_2.visible = false
  L9_2 = L17_1.units
  L9_2 = L9_2.by_id
  L10_2 = A0_2.unit
  L10_2 = L10_2.def
  L10_2 = L10_2.id
  L9_2 = L9_2[L10_2]
  L10_2 = {}
  L11_2 = L9_2.unit_type
  L12_2 = L6_1.unit_type
  L12_2 = L12_2.titan
  if L11_2 == L12_2 then
    L11_2 = L17_1.titans_skins
    L11_2 = L11_2.by_hero_id
    L12_2 = L9_2.id
    L10_2 = L11_2[L12_2]
  else
    L11_2 = L9_2.unit_type
    L12_2 = L6_1.unit_type
    L12_2 = L12_2.hero
    if L11_2 == L12_2 then
      L11_2 = L17_1.skins
      L11_2 = L11_2.by_hero_id
      L12_2 = L9_2.id
      L10_2 = L11_2[L12_2]
    end
  end
  if L10_2 then
    L11_2 = false
    L12_2 = pairs
    L13_2 = L10_2
    L12_2, L13_2, L14_2 = L12_2(L13_2)
    for L15_2, L16_2 in L12_2, L13_2, L14_2 do
      L17_2 = L16_2.is_default
      if not L17_2 then
        L11_2 = true
        break
      end
    end
    L12_2 = A0_2.gui
    L13_2 = L12_2
    L12_2 = L12_2.findWidget
    L14_2 = "skins"
    L12_2 = L12_2(L13_2, L14_2)
    L12_2.visible = L11_2
  else
    L11_2 = A0_2.gui
    L12_2 = L11_2
    L11_2 = L11_2.findWidget
    L13_2 = "skins"
    L11_2 = L11_2(L12_2, L13_2)
    L11_2.visible = false
  end
end

L51_1.prepare_gui = L55_1
L55_1 = {}
L56_1 = {}
L57_1 = 42
L58_1 = 16
L59_1 = 31
L60_1 = 51
L56_1[1] = L57_1
L56_1[2] = L58_1
L56_1[3] = L59_1
L56_1[4] = L60_1
L57_1 = {}
L58_1 = 44
L59_1 = 13
L60_1 = 25
L61_1 = 38
L57_1[1] = L58_1
L57_1[2] = L59_1
L57_1[3] = L60_1
L57_1[4] = L61_1
L55_1[1] = L56_1
L55_1[2] = L57_1

function L56_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2
  L1_2 = L32_1
  L1_2 = L1_2()
  A0_2.battle_model = L1_2
  
  function L2_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    if A1_3 then
      L2_3 = L38_1
      if L2_3 then
        L2_3 = L17_1.titans_relics
        L2_3 = L2_3.by_id
        L3_3 = L38_1
        L2_3 = L2_3[L3_3]
        if L2_3 then
          L2_3 = {}
          L3_3 = {}
          L3_3.slot = 0
          L4_3 = L38_1
          L3_3.id = L4_3
          L3_3.tag = "any"
          L2_3[1] = L3_3
          A0_3.relics_chain = L2_3
        end
      end
    else
      L2_3 = L38_1
      if L2_3 then
        L2_3 = L17_1.relics
        L2_3 = L2_3.by_id
        L3_3 = L38_1
        L2_3 = L2_3[L3_3]
        if L2_3 then
          L2_3 = {}
          L3_3 = {}
          L3_3.slot = 0
          L4_3 = L38_1
          L3_3.id = L4_3
          L3_3.tag = "any"
          L2_3[1] = L3_3
          A0_3.relics_chain = L2_3
        end
      end
    end
  end
  
  function L3_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L1_3 = false
    L2_3 = ipairs
    L3_3 = L55_1[1]
    L2_3, L3_3, L4_3 = L2_3(L3_3)
    for L5_3, L6_3 in L2_3, L3_3, L4_3 do
      if L6_3 == A0_3 then
        L1_3 = true
        break
      end
    end
    if L1_3 then
      L2_3 = 2
      if L2_3 then
        goto lbl_18
      end
    end
    L2_3 = 1
    ::lbl_18::
    return L2_3
  end
  
  L4_2 = {}
  L5_2 = nil
  L6_2 = L35_1
  if L6_2 then
    L6_2 = L3_2
    L7_2 = L36_1
    L6_2 = L6_2(L7_2)
    L7_2 = L0_1.copy
    L8_2 = L55_1[L6_2]
    L7_2 = L7_2(L8_2)
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = L7_2
    L10_2 = L36_1
    L8_2(L9_2, L10_2)
    L8_2 = 1
    L9_2 = 5
    L10_2 = 1
    for L11_2 = L8_2, L9_2, L10_2 do
      L12_2 = L17_1.units
      L12_2 = L12_2.by_id
      L13_2 = L7_2[L11_2]
      L12_2 = L12_2[L13_2]
      L13_2 = L17_1
      L14_2 = L13_2
      L13_2 = L13_2.find_default_skin
      L15_2 = L12_2.id
      L16_2 = nil
      L13_2 = L13_2(L14_2, L15_2, L16_2)
      L14_2 = {}
      L15_2 = L7_2[L11_2]
      L14_2.id = L15_2
      L15_2 = L12_2.unit_type
      L14_2.type = L15_2
      L14_2.level = 20
      L14_2.rank = 12
      L14_2.stars = 1
      L15_2 = {}
      L16_2 = 40
      L17_2 = 40
      L18_2 = 40
      L19_2 = 40
      L20_2 = 40
      L21_2 = 40
      L22_2 = 40
      L23_2 = 40
      L15_2[1] = L16_2
      L15_2[2] = L17_2
      L15_2[3] = L18_2
      L15_2[4] = L19_2
      L15_2[5] = L20_2
      L15_2[6] = L21_2
      L15_2[7] = L22_2
      L15_2[8] = L23_2
      L14_2.skills = L15_2
      L15_2 = {}
      L14_2.equip = L15_2
      L15_2 = L7_2[L11_2]
      L16_2 = L36_1
      if L15_2 == L16_2 then
        L15_2 = L12_2.resonance_effect
        if L15_2 then
          L15_2 = 15
          if L15_2 then
            goto lbl_67
          end
        end
      end
      L15_2 = 0
      ::lbl_67::
      L14_2.resonance_level = L15_2
      if L13_2 then
        L15_2 = L13_2.id
        if L15_2 then
          goto lbl_74
        end
      end
      L15_2 = nil
      ::lbl_74::
      L14_2.active_skin = L15_2
      if L11_2 == 1 then
        L15_2 = L2_2
        L16_2 = L14_2
        L17_2 = L5_2
        L15_2(L16_2, L17_2)
      end
      L15_2 = L14_2.id
      L16_2 = L36_1
      if L15_2 == L16_2 then
        L15_2 = L37_1
        if L15_2 then
          L15_2 = L37_1
          L14_2.active_skin = L15_2
        end
      end
      L4_2[L11_2] = L14_2
    end
  else
    L6_2 = L17_1.units
    L6_2 = L6_2.by_id
    L7_2 = L36_1
    L6_2 = L6_2[L7_2]
    L7_2 = L17_1
    L8_2 = L7_2
    L7_2 = L7_2.find_default_skin
    L9_2 = L36_1
    L10_2 = nil
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    if not L7_2 then
      L7_2 = {}
    end
    L8_2 = L6_2.unit_type
    L9_2 = L6_1.unit_type
    L9_2 = L9_2.titan
    L5_2 = L8_2 == L9_2
    L8_2 = {}
    L9_2 = L36_1
    L8_2.id = L9_2
    L9_2 = L6_2.unit_type
    L8_2.type = L9_2
    L8_2.level = 20
    if L5_2 then
      L9_2 = 6
      if L9_2 then
        goto lbl_124
      end
    end
    L9_2 = 12
    ::lbl_124::
    L8_2.rank = L9_2
    L8_2.stars = 1
    if L5_2 then
      L9_2 = {}
      L10_2 = 10
      L11_2 = 10
      L12_2 = 10
      L13_2 = 10
      L14_2 = 10
      L15_2 = 10
      L9_2[1] = L10_2
      L9_2[2] = L11_2
      L9_2[3] = L12_2
      L9_2[4] = L13_2
      L9_2[5] = L14_2
      L9_2[6] = L15_2
      if L9_2 then
        goto lbl_146
      end
    end
    L9_2 = {}
    L10_2 = 40
    L11_2 = 40
    L12_2 = 40
    L13_2 = 40
    L14_2 = 40
    L15_2 = 40
    L9_2[1] = L10_2
    L9_2[2] = L11_2
    L9_2[3] = L12_2
    L9_2[4] = L13_2
    L9_2[5] = L14_2
    L9_2[6] = L15_2
    ::lbl_146::
    L8_2.skills = L9_2
    L9_2 = L6_2.resonance_effect
    if L9_2 then
      L9_2 = 15
      if L9_2 then
        goto lbl_154
      end
    end
    L9_2 = 0
    ::lbl_154::
    L8_2.resonance_level = L9_2
    L9_2 = L37_1
    if not L9_2 then
      L9_2 = L7_2.id
    end
    L8_2.active_skin = L9_2
    L9_2 = {}
    L8_2.equip = L9_2
    L9_2 = L2_2
    L10_2 = L8_2
    L11_2 = L5_2
    L9_2(L10_2, L11_2)
    L4_2[1] = L8_2
    L9_2 = 1
    L10_2 = L42_1
    if L10_2 then
      L9_2 = L9_2 + 1
      L10_2 = L17_1.units
      L10_2 = L10_2.by_id
      L11_2 = L42_1
      L10_2 = L10_2[L11_2]
      L11_2 = L17_1
      L12_2 = L11_2
      L11_2 = L11_2.find_default_skin
      L13_2 = L42_1
      L14_2 = nil
      L11_2 = L11_2(L12_2, L13_2, L14_2)
      L7_2 = L11_2 or L7_2
      if not L11_2 then
        L11_2 = {}
        L7_2 = L11_2
      end
      L11_2 = {}
      L12_2 = L42_1
      L11_2.id = L12_2
      L12_2 = L10_2.unit_type
      L11_2.type = L12_2
      L11_2.level = 20
      L11_2.rank = 12
      L11_2.stars = 1
      L12_2 = {}
      L13_2 = 20
      L14_2 = 20
      L15_2 = 20
      L16_2 = 20
      L17_2 = 20
      L18_2 = 20
      L19_2 = 20
      L20_2 = 20
      L12_2[1] = L13_2
      L12_2[2] = L14_2
      L12_2[3] = L15_2
      L12_2[4] = L16_2
      L12_2[5] = L17_2
      L12_2[6] = L18_2
      L12_2[7] = L19_2
      L12_2[8] = L20_2
      L11_2.skills = L12_2
      L12_2 = L7_2.id
      L11_2.active_skin = L12_2
      L12_2 = L2_2
      L13_2 = L11_2
      L14_2 = L5_2
      L12_2(L13_2, L14_2)
      L4_2[L9_2] = L11_2
    end
    L10_2 = L43_1
    if L10_2 then
      L9_2 = L9_2 + 1
      L10_2 = L17_1.units
      L10_2 = L10_2.by_id
      L11_2 = L43_1
      L10_2 = L10_2[L11_2]
      L11_2 = L17_1
      L12_2 = L11_2
      L11_2 = L11_2.find_default_skin
      L13_2 = L43_1
      L14_2 = nil
      L11_2 = L11_2(L12_2, L13_2, L14_2)
      L7_2 = L11_2 or L7_2
      if not L11_2 then
        L11_2 = {}
        L7_2 = L11_2
      end
      L11_2 = {}
      L12_2 = L43_1
      L11_2.id = L12_2
      L12_2 = L10_2.unit_type
      L11_2.type = L12_2
      L11_2.level = 20
      L11_2.rank = 12
      L11_2.stars = 1
      L12_2 = {}
      L13_2 = 20
      L14_2 = 20
      L15_2 = 20
      L16_2 = 20
      L17_2 = 20
      L18_2 = 20
      L19_2 = 20
      L20_2 = 20
      L12_2[1] = L13_2
      L12_2[2] = L14_2
      L12_2[3] = L15_2
      L12_2[4] = L16_2
      L12_2[5] = L17_2
      L12_2[6] = L18_2
      L12_2[7] = L19_2
      L12_2[8] = L20_2
      L11_2.skills = L12_2
      L12_2 = L7_2.id
      L11_2.active_skin = L12_2
      L12_2 = L2_2
      L13_2 = L11_2
      L14_2 = L5_2
      L12_2(L13_2, L14_2)
      L4_2[L9_2] = L11_2
    end
  end
  L7_2 = L1_2
  L6_2 = L1_2.init_left_camp
  L8_2 = L4_2
  L6_2(L7_2, L8_2)
  L7_2 = L1_2
  L6_2 = L1_2.init_monsters
  L8_2 = L5_2
  L6_2(L7_2, L8_2)
  L6_2 = L33_1
  L7_2 = L1_2
  L6_2 = L6_2(L7_2)
  A0_2.battle = L6_2
  L6_2 = L23_1
  L7_2 = A0_2
  L6_2 = L6_2(L7_2)
  A0_2._resources_checker = L6_2
  L7_2 = L1_2
  L6_2 = L1_2.preload_resources
  L8_2 = A0_2._resources_checker
  L6_2(L7_2, L8_2)
  L6_2 = A0_2._resources_checker
  L7_2 = L6_2
  L6_2 = L6_2.attach
  L6_2(L7_2)
end

L51_1.create_battle = L56_1

function L56_1(A0_2)
  local L1_2, L2_2
  L1_2 = L51_1.baseclass
  L1_2 = L1_2.discard
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2._resources_checker
  if L1_2 then
    L1_2 = A0_2._resources_checker
    L2_2 = L1_2
    L1_2 = L1_2.detach
    L1_2(L2_2)
  end
end

L51_1.discard = L56_1

function L56_1(A0_2, ...)
  local L1_2
end

L51_1.setup_heroes_buttons = L56_1

function L56_1(A0_2, ...)
  local L1_2
end

L51_1.update_stage_progress = L56_1

function L56_1(A0_2, ...)
  local L1_2
end

L51_1.set_gold = L56_1

function L56_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2.unit
  L2_2 = L2_2.hp
  L3_2 = A0_2.current_hp
  if L2_2 < L3_2 then
    L2_2 = A0_2.unit
    L2_2 = L2_2.hp
    A0_2.current_hp = L2_2
    L2_2 = A0_2.current_hp
    if L2_2 ~= 0 then
      L2_2 = A0_2.battle_model
      L3_2 = L2_2
      L2_2 = L2_2.foreach_alive_unit
      L4_2 = L6_1.camp
      L4_2 = L4_2.left
      L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
      for L5_2 in L2_2, L3_2, L4_2 do
      end
    else
      L2_2 = A0_2.unit
      L2_2 = L2_2.rebirth_timer
      if not L2_2 then
        L2_2 = application
        L2_2 = L2_2.thread
        L3_2 = L2_2
        L2_2 = L2_2.AddThread
        
        function L4_2()
          local L0_3, L1_3, L2_3
          L0_3 = L0_1.pause
          L1_3 = 5
          L0_3(L1_3)
          L0_3 = false
          L44_1 = L0_3
          L0_3 = L1_1
          L1_3 = L0_3
          L0_3 = L0_3.pop_current
          L0_3(L1_3)
          L0_3 = A0_2
          L1_3 = L0_3
          L0_3 = L0_3.show_scene
          L2_3 = "TestAnimationScene"
          L0_3(L1_3, L2_3)
        end
        
        L2_2(L3_2, L4_2)
      end
    end
  end
  L2_2 = A0_2.unit
  L2_2 = L2_2.hp
  A0_2.current_hp = L2_2
  L2_2 = A0_2._active_use_hero_button
  if L2_2 then
    L2_2 = MyGUI
    L2_2 = L2_2.InputManager
    L2_2 = L2_2.getInstancePtr
    L2_2 = L2_2()
    L3_2 = L2_2
    L2_2 = L2_2.getMousePosition
    L2_2 = L2_2(L3_2)
    L3_2 = A0_2.gui
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "ult"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = A0_2.battle
    L5_2 = L4_2
    L4_2 = L4_2.set_target_select
    L6_2 = A0_2._active_use_hero_button
    L7_2 = Sandbox
    L7_2 = L7_2.Vector2f
    L8_2 = L2_2.left
    L9_2 = L2_2.top
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = L3_2.absoluteRect
    L9_2 = L8_2
    L8_2 = L8_2.insidef
    L10_2 = L2_2
    L8_2, L9_2, L10_2 = L8_2(L9_2, L10_2)
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  end
  L2_2 = A0_2.battle_model
  L3_2 = L2_2
  L2_2 = L2_2.get_specific_hero
  L4_2 = L36_1
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = A0_2.gui
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "animate_select_target"
    L3_2 = L3_2(L4_2, L5_2)
    L5_2 = L2_2
    L4_2 = L2_2.can_cast_manual_skill
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L3_2.visible = true
    else
      L3_2.visible = false
    end
  end
  L4_2 = A0_2
  L3_2 = A0_2.check_start_transition
  L3_2(L4_2)
end

L51_1.update = L56_1

function L56_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = string
  L1_2 = L1_2.gsub
  L2_2 = L4_1.format_date_time
  L3_2 = application
  L3_2 = L3_2.app
  L3_2 = L3_2.TimeUSec
  L3_2 = L3_2 / 1000000
  L2_2 = L2_2(L3_2)
  L3_2 = "[ ./:]"
  L4_2 = "_"
  return L1_2(L2_2, L3_2, L4_2)
end

L51_1.startup_prefix = L56_1

function L56_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = GHL
  L3_2 = L3_2.Key
  L3_2 = L3_2.KEY_LEFT
  if A1_2 == L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.on_move_left_MouseButtonClick
    L3_2(L4_2)
  else
    L3_2 = GHL
    L3_2 = L3_2.Key
    L3_2 = L3_2.KEY_RIGHT
    if A1_2 == L3_2 then
      L4_2 = A0_2
      L3_2 = A0_2.on_move_right_MouseButtonClick
      L3_2(L4_2)
    else
      L3_2 = GHL
      L3_2 = L3_2.Key
      L3_2 = L3_2.KEY_UP
      if A1_2 == L3_2 then
        L4_2 = A0_2
        L3_2 = A0_2.on_idle_MouseButtonClick
        L3_2(L4_2)
      else
        L3_2 = GHL
        L3_2 = L3_2.Key
        L3_2 = L3_2.KEY_R
        if A1_2 == L3_2 then
          L3_2 = A0_2.text_input_wnd_active
          if not L3_2 then
            L3_2 = L1_1
            L4_2 = L3_2
            L3_2 = L3_2.pop_current
            L3_2(L4_2)
            L4_2 = A0_2
            L3_2 = A0_2.show_scene
            L5_2 = "TestAnimationScene"
            L3_2(L4_2, L5_2)
        end
        else
          L3_2 = GHL
          L3_2 = L3_2.Key
          L3_2 = L3_2.KEY_S
          if A1_2 == L3_2 then
            L3_2 = A0_2.text_input_wnd_active
            if not L3_2 then
              L4_2 = A0_2
              L3_2 = A0_2.on_screenshot_MouseButtonClick
              L3_2(L4_2)
            end
          end
        end
      end
    end
  end
end

L51_1.on_key_down = L56_1

function L56_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "not_preloaded"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L3_1.escape_color
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L2_2.caption = L3_2
end

L51_1.set_not_preloaded = L56_1
return L51_1
