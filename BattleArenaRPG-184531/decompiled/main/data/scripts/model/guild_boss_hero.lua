local L0_150655, L4_150659 = require, "utils.common"
L0_150655 = L0_150655(L4_150659)
L4_150659 = require
local L4_150659, L2_150657 = L4_150659("model.constants"), "model.constants"
L2_150657 = require
L2_150657 = L2_150657("utils.unit_utils")
local L3_150658 = L0_150655.class()

function L3_150658.get_hp_percent(A0_150660)
  local L1_150661, L2_150662
  L1_150661 = A0_150660.is_dead
  L1_150661 = L1_150661 or 0
  if L1_150661 == 0 then
    L2_150662 = A0_150660.hp_percent
    if L2_150662 ~= 0 then
      L2_150662 = A0_150660.hp_percent
      return L2_150662
    else
      L2_150662 = 100
      return L2_150662
    end
  else
    L2_150662 = 0
    return L2_150662
  end
end

function L3_150658.dump(A0_150663, A1_150664)
  local L2_150665, L3_150666
  L2_150665 = A0_150663.def
  local L3_150666, L4_150667 = {}, nil
  L4_150667 = L2_150657.get_unit_model
  L4_150667 = L4_150667(A0_150663.root, A0_150663.id)
  local L5_150668 = L4_150667:dump()
  L5_150668 = L5_150668 or {}
  local L8_150671 = A0_150663.root.guild_boss_heroes:need_reset(A1_150664)
  if L8_150671 then
    L5_150668.hp_percent = 100
    L5_150668.mp_percent = 0
    L5_150668.is_dead = false
  else
    L8_150671 = A0_150663.get_hp_percent
    local L8_150671, L7_150670 = L8_150671(A0_150663), A0_150663
    L5_150668.hp_percent = L8_150671
    L8_150671 = A0_150663.mp_percent
    L5_150668.mp_percent = L8_150671
    L8_150671 = A0_150663.is_dead
    L8_150671 = L8_150671 == 1
    L5_150668.is_dead = L8_150671
  end
  return L5_150668
end

return L3_150658
