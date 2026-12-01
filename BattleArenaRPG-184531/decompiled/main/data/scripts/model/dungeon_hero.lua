local L0_147568, L4_147572 = require, "utils.common"
L0_147568 = L0_147568(L4_147572)
L4_147572 = require
local L4_147572, L2_147570 = L4_147572("model.constants"), "model.constants"
L2_147570 = require
L2_147570 = L2_147570("utils.unit_utils")
local L3_147571 = L0_147568.class()

function L3_147571.get_hp_percent(A0_147573)
  local L1_147574, L2_147575
  L1_147574 = A0_147573.is_dead
  L1_147574 = L1_147574 or 0
  if L1_147574 == 0 then
    L2_147575 = A0_147573.hp_percent
    if L2_147575 ~= 0 then
      L2_147575 = A0_147573.hp_percent
      return L2_147575
    else
      L2_147575 = 100
      return L2_147575
    end
  else
    L2_147575 = 0
    return L2_147575
  end
end

function L3_147571.dump(A0_147576)
  local L1_147577
  L1_147577 = A0_147576.def
  local L2_147578 = L2_147570.get_unit_model
  L2_147578 = L2_147578(A0_147576.root, A0_147576.id)
  local L3_147579 = L2_147578:dump()
  L3_147579 = L3_147579 or {}
  local L4_147580 = A0_147576.root.dungeon:need_reset()
  if L4_147580 then
    L3_147579.hp_percent = 100
    L3_147579.mp_percent = 0
    L3_147579.is_dead = false
  else
    local L5_147581, L6_147582 = A0_147576:get_hp_percent(), A0_147576
    L3_147579.hp_percent = L5_147581
    L5_147581 = A0_147576.mp_percent
    L3_147579.mp_percent = L5_147581
    L5_147581 = A0_147576.is_dead
    L5_147581 = L5_147581 == 1
    L3_147579.is_dead = L5_147581
  end
  return L3_147579
end

function L3_147571.restart(A0_147583)
  if A0_147583.is_dead == 0 then
    A0_147583.hp_percent = 0
    A0_147583.mp_percent = 0
  end
end

return L3_147571
