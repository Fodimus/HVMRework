local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "battle.battle"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = L1_1
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "battle.pvp_battle"
L5_1 = L5_1(L6_1)
L6_1 = L5_1.center_background
L4_1.center_background = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.get_background
  L4_2 = A1_2.rand
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.bg = L2_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = false
  L2_2(L3_2, L4_2, L5_2)
end

L4_1._init = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L2_2 = "bg_tutorial"
  L3_2 = L3_1.dungeon_settings
  L3_2 = L3_2.battle_bg_list
  if L3_2 then
    L4_2 = next
    L5_2 = L3_2
    L4_2 = L4_2(L5_2)
    if L4_2 then
      goto lbl_12
    end
  end
  do return L2_2 end
  ::lbl_12::
  L4_2 = L2_1.instance
  L5_2 = L4_2.model
  L5_2 = L5_2.dungeon
  L7_2 = L5_2
  L6_2 = L5_2.get_level
  L6_2 = L6_2(L7_2)
  L8_2 = L4_2
  L7_2 = L4_2.get_user_profile_data
  L9_2 = "dungeon_battle_bg"
  L7_2 = L7_2(L8_2, L9_2)
  if not L7_2 then
    L7_2 = {}
  end
  L8_2 = L3_1.dungeon_settings
  L8_2 = L8_2.battle_bg_repeate
  L9_2 = {}
  L10_2 = {}
  L11_2 = ipairs
  L12_2 = L7_2
  L11_2, L12_2, L13_2 = L11_2(L12_2)
  for L14_2, L15_2 in L11_2, L12_2, L13_2 do
    L16_2 = L15_2.level
    if L16_2 == L6_2 then
      L16_2 = L15_2.bg
      return L16_2
    end
    L16_2 = table
    L16_2 = L16_2.insert
    L17_2 = L10_2
    L18_2 = L15_2.bg
    L16_2(L17_2, L18_2)
  end
  L11_2 = pairs
  L12_2 = L3_2
  L11_2, L12_2, L13_2 = L11_2(L12_2)
  for L14_2, L15_2 in L11_2, L12_2, L13_2 do
    L16_2 = L0_1.is_element_in_table
    L17_2 = L10_2
    L18_2 = L15_2
    L16_2 = L16_2(L17_2, L18_2)
    if not L16_2 then
      L16_2 = table
      L16_2 = L16_2.insert
      L17_2 = L9_2
      L18_2 = L15_2
      L16_2(L17_2, L18_2)
    end
  end
  L12_2 = A1_2
  L11_2 = A1_2.random
  L13_2 = 1
  L14_2 = #L9_2
  L11_2 = L11_2(L12_2, L13_2, L14_2)
  L12_2 = L9_2[L11_2]
  if not L12_2 then
    return L2_2
  end
  L13_2 = log
  L13_2 = L13_2.info
  L14_2 = "[BSDungeonBattle] set background "
  L15_2 = L12_2
  L13_2(L14_2, L15_2)
  L13_2 = table
  L13_2 = L13_2.insert
  L14_2 = L7_2
  L15_2 = {}
  L15_2.level = L6_2
  L15_2.bg = L12_2
  L13_2(L14_2, L15_2)
  while true do
    L13_2 = #L7_2
    if not (L8_2 < L13_2) then
      break
    end
    L13_2 = table
    L13_2 = L13_2.remove
    L14_2 = L7_2
    L15_2 = 1
    L13_2(L14_2, L15_2)
  end
  L14_2 = L4_2
  L13_2 = L4_2.set_user_profile_data
  L15_2 = "dungeon_battle_bg"
  L16_2 = L7_2
  L13_2(L14_2, L15_2, L16_2)
  return L12_2
end

L4_1.get_background = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = assert
  L2_2 = A0_2.bg
  L1_2(L2_2)
  L1_2 = application
  L1_2 = L1_2.background_file
  L2_2 = "gamedata/art/backgrounds/"
  L3_2 = A0_2.bg
  L2_2 = L2_2 .. L3_2
  return L1_2(L2_2)
end

L4_1.get_background_file = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  L1_2 = L4_1.baseclass
  L1_2 = L1_2.load_background
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.center_background
  L1_2(L2_2)
end

L4_1.load_background = L6_1
return L4_1
