local L0_1, L1_1, L2_1, L3_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "battle.unit"
L1_1 = L1_1(L2_1)
L2_1 = L0_1.class
L3_1 = L1_1
L2_1 = L2_1(L3_1)

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L2_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A0_2.bars
  L4_2 = L3_2
  L3_2 = L3_2.hide
  L3_2(L4_2)
end

L2_1._init = L3_1

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = ""
  L4_2 = A0_2.model
  L4_2 = L4_2.boss_skin
  if L4_2 then
    L4_2 = A0_2.model
    L4_2 = L4_2.boss_skin
    if 0 < L4_2 then
      L4_2 = "_"
      L5_2 = A0_2.model
      L5_2 = L5_2.boss_skin
      L3_2 = L4_2 .. L5_2
    end
  end
  L4_2 = A1_2
  L5_2 = L3_2
  A1_2 = L4_2 .. L5_2
  L5_2 = A0_2
  L4_2 = A0_2.start_animation
  L6_2 = A1_2
  L7_2 = A2_2
  L4_2(L5_2, L6_2, L7_2)
end

L2_1.do_action = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L2_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.bars
  L3_2 = L2_2
  L2_2 = L2_2.hide
  L2_2(L3_2)
end

L2_1.update = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L2_1.baseclass
  L2_2 = L2_2.update_hp
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.battle
  L2_2 = L2_2.ui
  L2_2 = L2_2.update_hp_progress
  if L2_2 then
    L2_2 = A0_2.is_dead
    if L2_2 then
      L2_2 = A0_2.battle
      L2_2 = L2_2.ui
      L3_2 = L2_2
      L2_2 = L2_2.update_hp_progress
      L4_2 = 0
      L2_2(L3_2, L4_2)
    else
      L2_2 = A0_2.battle
      L2_2 = L2_2.ui
      L3_2 = L2_2
      L2_2 = L2_2.update_hp_progress
      L4_2 = A0_2.model
      L5_2 = L4_2
      L4_2 = L4_2.get_visible_hp
      L4_2, L5_2 = L4_2(L5_2)
      L2_2(L3_2, L4_2, L5_2)
    end
  end
end

L2_1.update_hp = L3_1
return L2_1
