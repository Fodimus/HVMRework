local L0_125659 = require, "utils.common"
local L0_125659, L1_125660 = L0_125659("utils.common"), "utils.common"
L1_125660 = require
L1_125660 = L1_125660("model.battle.unit")
local L2_125661 = L0_125659.class, L1_125660
local L2_125661, L3_125662 = L2_125661(L1_125660), L1_125660

function L3_125662(A0_125663, A1_125664, A2_125665)
  local L4_125666 = L2_125661.baseclass._init, A0_125663, A1_125664
  local L5_125667 = A0_125663, A1_125664, A2_125665
  L4_125666(L5_125667, A1_125664, A2_125665)
  local L6_125668 = A1_125664
end

L2_125661._init = L3_125662

function L3_125662(A0_125669, A1_125670, A2_125671)
  if A0_125669.battle:attack_is_blocked() then
    return
  end
  local L3_125672 = L2_125661.baseclass.update_skills, A0_125669
  local L4_125673 = A0_125669, A1_125670
  local L5_125674 = A1_125670, A2_125671
  L3_125672(L4_125673, L5_125674, A2_125671)
  local L6_125675 = A2_125671
end

L2_125661.update_skills = L3_125662

function L3_125662(A0_125676, A1_125677)
  if A0_125676.battle:attack_is_blocked() then
    return nil
  end
  local L2_125678 = L2_125661.baseclass.ai_find_skill_to_cast, A0_125676
  local L3_125679 = A0_125676, A1_125677
  do return L2_125678(L3_125679, A1_125677) end
  local L4_125680 = A1_125677
end

L2_125661.ai_find_skill_to_cast = L3_125662
return L2_125661
