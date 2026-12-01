local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "battle.battle"
L1_1 = L1_1(L2_1)
L2_1 = L0_1.class
L3_1 = L1_1
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "battle.pvp_battle"
L3_1 = L3_1(L4_1)
L4_1 = L3_1.center_background
L2_1.center_background = L4_1
L4_1 = L3_1.show_soul
L2_1.show_soul = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  A0_2.bg = "bg_bastion"
  L2_2 = L2_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = false
  L2_2(L3_2, L4_2, L5_2)
end

L2_1._init = L4_1

function L4_1(A0_2)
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

L2_1.get_background_file = L4_1

function L4_1(A0_2)
  local L1_2, L2_2
  L1_2 = L2_1.baseclass
  L1_2 = L1_2.load_background
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.center_background
  L1_2(L2_2)
end

L2_1.load_background = L4_1

function L4_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.restore_from_represent
  if L1_2 then
    return
  end
  L1_2 = L2_1.baseclass
  L1_2 = L1_2.start
  L2_2 = A0_2
  L1_2(L2_2)
end

L2_1.start = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  A0_2.restore_from_represent = nil
  L3_2 = A0_2
  L2_2 = A0_2.remove_effects
  L2_2(L3_2)
  L2_2 = {}
  L3_2 = A0_2.units
  if L3_2 then
    L3_2 = pairs
    L4_2 = A0_2.units
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L8_2 = table
      L8_2 = L8_2.insert
      L9_2 = L2_2
      L10_2 = L7_2
      L8_2(L9_2, L10_2)
    end
  end
  L3_2 = ipairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = L7_2
    L8_2 = L7_2.discard
    L8_2(L9_2)
  end
  L3_2 = {}
  A0_2.units = L3_2
  L3_2 = A0_2.effects
  if L3_2 then
    L3_2 = A0_2.effects
    L4_2 = L3_2
    L3_2 = L3_2.destroy
    L3_2(L4_2)
  end
  L3_2 = A0_2._target_selector
  if L3_2 then
    L3_2 = A0_2._target_selector
    L4_2 = L3_2
    L3_2 = L3_2.destroy
    L3_2(L4_2)
  end
  A1_2.delegate = A0_2
  A0_2.model = A1_2
  L4_2 = A0_2
  L3_2 = A0_2.start
  L3_2(L4_2)
end

L2_1.on_next_battle_start = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = pairs
  L2_2 = A0_2.units
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = A0_2.thread
    L7_2 = L6_2
    L6_2 = L6_2.AddThread
    
    function L8_2()
      local L0_3, L1_3, L2_3
      L0_3 = L5_2
      L1_3 = L0_3
      L0_3 = L0_3.disapear
      L2_3 = A0_2.thread
      L0_3(L1_3, L2_3)
    end
    
    L6_2(L7_2, L8_2)
  end
end

L2_1.clear_units = L4_1
return L2_1
